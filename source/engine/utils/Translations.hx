package engine.utils;

import sys.io.File;

/**
    I will implement this to translate the game as you make a little message.

    God, please remember this.

    --PlayStudioDev
**/
class Translations
{
    function loadTranslationFile(curFileName:String) {
        var content = File.getContent(Paths.getTranslationFile(curFileName + ".lang"));
        trace(content.charAt(0));
    }
}