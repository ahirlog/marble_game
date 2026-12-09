#!/usr/bin/env python3
"""Synthesizes the game's sound effects into assets/audio/*.wav.

Pure standard library (no numpy), deterministic output, license-free.
Run from the project root:  python3 tool/generate_sfx.py
"""

import math
import os
import random
import struct
import wave

RATE = 22050
OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'audio')


def envelope(i, n, attack=0.005, release=0.6):
    """Linear attack, exponential-ish release. Values 0..1."""
    t = i / RATE
    a = min(1.0, t / attack) if attack > 0 else 1.0
    r = (1 - i / n) ** (1 / max(release, 1e-3) * 0.6 + 0.4)
    return a * r


def tone(freq, dur, wave_type='sine', vol=0.5, attack=0.005, release=0.6, sweep_to=None):
    n = int(RATE * dur)
    out = []
    phase = 0.0
    for i in range(n):
        f = freq if sweep_to is None else freq + (sweep_to - freq) * (i / n)
        phase += 2 * math.pi * f / RATE
        if wave_type == 'sine':
            s = math.sin(phase)
        elif wave_type == 'triangle':
            s = 2 / math.pi * math.asin(math.sin(phase))
        else:  # soft square
            s = math.tanh(3 * math.sin(phase))
        out.append(s * vol * envelope(i, n, attack, release))
    return out


def noise(dur, vol=0.5, smooth=0.0, seed=7, attack=0.001, release=0.3):
    rnd = random.Random(seed)
    n = int(RATE * dur)
    out = []
    prev = 0.0
    for i in range(n):
        s = rnd.uniform(-1, 1)
        prev = prev * smooth + s * (1 - smooth)
        out.append(prev * vol * envelope(i, n, attack, release))
    return out


def mix(*tracks, offsets=None):
    offsets = offsets or [0] * len(tracks)
    n = max(len(t) + int(o * RATE) for t, o in zip(tracks, offsets))
    out = [0.0] * n
    for t, o in zip(tracks, offsets):
        start = int(o * RATE)
        for i, s in enumerate(t):
            out[start + i] += s
    return out


def swell(samples):
    """Rise then fall envelope, for the rotation whoosh."""
    n = len(samples)
    return [s * math.sin(math.pi * i / n) ** 1.5 for i, s in enumerate(samples)]


def write(name, samples):
    peak = max(1e-9, max(abs(s) for s in samples))
    scale = min(1.0, 0.9 / peak)
    path = os.path.join(OUT, f'{name}.wav')
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b''.join(struct.pack('<h', int(s * scale * 32767)) for s in samples))
    print(f'wrote {path} ({len(samples) / RATE:.2f}s)')


def main():
    os.makedirs(OUT, exist_ok=True)
    c5, e5, g5, c6 = 523.25, 659.25, 783.99, 1046.5

    write('place', mix(
        noise(0.05, vol=0.6, smooth=0.2, release=0.15),
        tone(1650, 0.07, vol=0.35, release=0.2),
        tone(420, 0.09, vol=0.4, release=0.25),
    ))
    write('rotate', swell(mix(
        noise(0.42, vol=0.35, smooth=0.92, release=1.0, seed=3),
        tone(260, 0.42, vol=0.12, sweep_to=520, release=1.0),
    )))
    write('win', mix(
        tone(c5, 0.16, 'triangle', 0.45),
        tone(e5, 0.16, 'triangle', 0.45),
        tone(g5, 0.16, 'triangle', 0.45),
        tone(c6, 0.55, 'triangle', 0.5, release=0.9),
        tone(c5 * 2 * 1.5, 0.5, 'sine', 0.12, release=0.9),
        offsets=[0, 0.11, 0.22, 0.33, 0.36],
    ))
    write('lose', mix(
        tone(g5 / 2, 0.2, 'triangle', 0.45),
        tone(e5 / 2, 0.2, 'triangle', 0.45),
        tone(c5 / 2, 0.5, 'triangle', 0.45, release=0.9),
        offsets=[0, 0.16, 0.32],
    ))
    write('draw', mix(
        tone(e5, 0.3, 'triangle', 0.35),
        tone(e5, 0.45, 'triangle', 0.35, release=0.9),
        offsets=[0, 0.2],
    ))
    write('tick', tone(1250, 0.045, vol=0.4, release=0.15))
    write('invalid', mix(
        tone(170, 0.14, 'square', 0.45, release=0.3),
        tone(120, 0.14, 'square', 0.3, release=0.3),
        offsets=[0, 0.03],
    ))
    write('tap', tone(880, 0.035, vol=0.3, release=0.12))


if __name__ == '__main__':
    main()
