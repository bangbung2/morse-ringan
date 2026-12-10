package com.nux.morse;

import android.media.AudioManager;
import android.media.AudioTrack;
import android.media.AudioFormat;

public class Sound {
    private AudioTrack track;

    public synchronized void beep(int ms, int hz) {
        stop();
        try {
            int sr = 44100;
            int n = Math.max(1, (int) (sr * ms / 1000.0));
            short[] buf = new short[n];
            double amp = 0.55;
            double f = hz <= 0 ? 600.0 : hz;
            for (int i = 0; i < n; i++) {
                double env = Math.min(1.0, Math.min(i / (sr * 0.008), (n - i) / (sr * 0.008)));
                buf[i] = (short) (Math.sin(2 * Math.PI * f * i / sr) * amp * Short.MAX_VALUE * env);
            }
            int minBuf = AudioTrack.getMinBufferSize(sr, AudioFormat.CHANNEL_OUT_MONO,
                    AudioFormat.ENCODING_PCM_16BIT);
            int bufSize = Math.max(minBuf, n * 2);
            track = new AudioTrack(AudioManager.STREAM_MUSIC, sr,
                    AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT,
                    bufSize, AudioTrack.MODE_STATIC);
            track.write(buf, 0, n);
            track.play();
        } catch (Exception e) {
            track = null;
        }
    }

    public synchronized void stop() {
        if (track != null) {
            try { track.stop(); } catch (Exception ignored) { }
            try { track.release(); } catch (Exception ignored) { }
            track = null;
        }
    }
}
