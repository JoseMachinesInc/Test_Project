package engine.services;

import flixel.FlxG;

/**
    Un simple servicio para imprimir mensajes en el Log de FlxG. Este servicio usa FlxG.log.add() y trace() a la vez.
**/
class Print
{
    public static function create(dataToPrint:Dynamic = "You just don't know to use this?") {
        trace(dataToPrint);
        FlxG.log.add(dataToPrint);
    }
}