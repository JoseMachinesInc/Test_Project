package engine.system;

import flixel.FlxG;
import flixel.input.gamepad.FlxGamepad;
import flixel.input.keyboard.FlxKey;

/**
 * Clase Controls
 * Maneja los inputs de teclado y gamepad en un solo lugar.
 */
class Controls
{
    public static var pad:FlxGamepad;

    // Definimos las acciones principales del jugador
    public static inline var LEFT:String    = "left";
    public static inline var RIGHT:String   = "right";
    public static inline var UP:String      = "up";
    public static inline var DOWN:String    = "down";
    //public static inline var JUMP:String    = "jump";
    public static inline var ACTION:String  = "action";
    public static inline var BACK:String    = "back";
    public static inline var ACCEPT:String  = "accept";
    public static inline var FULLSCREEN:String  = "fullscreen";
    public static inline var DEBUG1:String  = "debug1";
    public static inline var PAUSE:String  = "pause";

    // Asignaciones de teclado (puedes cambiar al gusto)
    static var keyMap:Map<String, Array<FlxKey>> = [
        LEFT   => [FlxKey.LEFT, FlxKey.A],
        RIGHT  => [FlxKey.RIGHT, FlxKey.D],
        UP     => [FlxKey.UP, FlxKey.W],
        DOWN   => [FlxKey.DOWN, FlxKey.S],
        //JUMP   => [FlxKey.SPACE],
        ACTION => [FlxKey.X, FlxKey.ENTER],
        BACK   => [FlxKey.ESCAPE],
        ACCEPT => [FlxKey.ENTER],
        FULLSCREEN => [FlxKey.F11],
        DEBUG1 => [FlxKey.SEVEN],
        PAUSE => [FlxKey.BACKSPACE]
    ];

    /**
     * Cambiar controles en runtime
     */
    public static function remap(action:String, keys:Array<FlxKey>):Void {
        if (keyMap.exists(action)) {
            keyMap[action] = keys;
        }
    }

    /**
     * Retorna si una acción está presionada
     */
    public static function pressed(action:String):Bool
    {
        if (!keyMap.exists(action)) return false;

        // Teclado
        if (FlxG.keys.anyPressed(keyMap[action]))
            return true;

        // Gamepad
        pad = FlxG.gamepads.firstActive;
        if (pad != null)
        {
            switch(action)
            {
                case LEFT:   if (pad.pressed.DPAD_LEFT || pad.analog.value.LEFT_STICK_X < -0.3) return true;
                case RIGHT:  if (pad.pressed.DPAD_RIGHT|| pad.analog.value.LEFT_STICK_X > 0.3) return true;
                case UP:     if (pad.pressed.DPAD_UP   || pad.analog.value.LEFT_STICK_Y < -0.3) return true;
                case DOWN:   if (pad.pressed.DPAD_DOWN || pad.analog.value.LEFT_STICK_Y > 0.3) return true;
                //case JUMP:   if (pad.pressed.A)          return true;
                case ACTION: if (pad.pressed.B)          return true;
                case BACK:   if (pad.pressed.B)       return true;
                case ACCEPT: if (pad.pressed.A)      return true;
                case PAUSE:  if (pad.pressed.START)  return true;
                default:
            }
        }
        return false;
    }

    /**
     * Retorna si una acción fue recién presionada
     */
    public static function justPressed(action:String):Bool
    {
        if (!keyMap.exists(action)) return false;

        if (FlxG.keys.anyJustPressed(keyMap[action]))
            return true;

        pad = FlxG.gamepads.firstActive;
        if (pad != null)
        {
            switch(action)
            {
                case LEFT:   if (pad.justPressed.DPAD_LEFT || pad.analog.value.LEFT_STICK_X < -0.3) return true;
                case RIGHT:  if (pad.justPressed.DPAD_RIGHT|| pad.analog.value.LEFT_STICK_X > 0.3) return true;
                case UP:     if (pad.justPressed.DPAD_UP   || pad.analog.value.LEFT_STICK_Y < -0.3) return true;
                case DOWN:   if (pad.justPressed.DPAD_DOWN || pad.analog.value.LEFT_STICK_Y > 0.3) return true;
                //case JUMP:   if (pad.justPressed.A)     return true;
                case ACTION: if (pad.justPressed.B)     return true;
                case BACK:   if (pad.justPressed.B)  return true;
                case ACCEPT: if (pad.justPressed.A) return true;
                case PAUSE:  if (pad.justPressed.START) return true;
                default:
            }
        }
        return false;
    }

    /**
     * Retorna si una acción fue soltada
     */
    public static function justReleased(action:String):Bool
    {
        if (!keyMap.exists(action)) return false;

        if (FlxG.keys.anyJustReleased(keyMap[action]))
            return true;

        pad = FlxG.gamepads.firstActive;
        if (pad != null)
        {
            switch(action)
            {
                case LEFT:   if (pad.justReleased.DPAD_LEFT)  return true;
                case RIGHT:  if (pad.justReleased.DPAD_RIGHT) return true;
                case UP:     if (pad.justReleased.DPAD_UP)    return true;
                case DOWN:   if (pad.justReleased.DPAD_DOWN)  return true;
                //case JUMP:   if (pad.justReleased.A)          return true;
                case ACTION: if (pad.justReleased.B)          return true;
                case BACK:   if (pad.justReleased.B)       return true;
                case ACCEPT: if (pad.justReleased.A)      return true;
                case PAUSE:  if (pad.justReleased.START)  return true;
                default:
            }
        }
        return false;
    }
}