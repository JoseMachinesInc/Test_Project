package engine.utils;

import flixel.sound.FlxSound;

/**
    Esta clase funciona para crear cosas con Beats y demás de la música... Gracias ChatGPT!!!
**/
class BPMManager {
    public static var bpm:Float = 120;         // Beats por minuto
    public static var crochet:Float = 500;     // Duración de un beat (ms)
    public static var stepCrochet:Float = 125; // Duración de un step (ms)

    public static var songPosition:Float = 0;  // Tiempo actual de la canción (ms)
    public static var music:FlxSound;          // Referencia a la música

    private static var lastReportedPos:Float = 0;

    // Configurar BPM
    public static function setBPM(newBPM:Float):Void {
        bpm = newBPM;
        crochet = (60 / bpm) * 1000;
        stepCrochet = crochet / 4;
    }

    // Vincular música (cuando hagas playMusic)
    public static function bindMusic(snd:FlxSound):Void {
        music = snd;
        reset();
    }

    // Resetear posición
    public static function reset():Void {
        songPosition = 0;
        lastReportedPos = 0;
    }

    // Actualizar songPosition, llamarlo en update(elapsed)
    public static function update(elapsed:Float):Void {
        if (music != null) {
            // Usar la posición real de la música para evitar desincronización
            songPosition = music.time;

            // Si la música se reinició
            if (songPosition < lastReportedPos) {
                reset();
            }

            lastReportedPos = songPosition;
        } else {
            songPosition += elapsed * 1000;
        }
    }

    public static function getBeat():Int {
        return Math.floor(songPosition / crochet);
    }

    public static function getStep():Int {
        return Math.floor(songPosition / stepCrochet);
    }
}


//Código por ChatGPT