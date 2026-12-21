declare name "SawSquareMIDI";
declare description "Stereo MIDI synth with Saw/Square selector and volume.";
declare license "MIT";
declare options "[midi:on][nvoices:16]";

import("stdfaust.lib");

// Controlli MIDI standard (nota, velocity, gate)
freq = hslider("freq [midi:keyon 60]", 261.63, 20, 20000, 0.01) : si.smoo;
gain = hslider("gain [midi:keyon 60]", 0.5, 0, 1, 0.01);
gate = button("gate");

// Parametri utente
wave_sel = nentry("Waveform [style:knob][0:Saw,1:Square]", 0, 0, 1, 1);
volume   = hslider("Volume [style:knob]", 0.3, 0, 1, 0.01) : si.smoo;

// Oscillatori (Saw e Square)
saw_osc    = os.sawtooth(freq);
square_osc = os.square(freq);

// Selezione 0 = Saw, 1 = Square
osc_mix = ba.if(wave_sel < 0.5, saw_osc, square_osc);

// Inviluppo semplice per evitare click quando rilascia la nota
env = gate : si.smoo;

// Segnale mono con velocity e volume -> stereo
synth_mono = osc_mix * gain * env * volume;
process = synth_mono <: _, _;
