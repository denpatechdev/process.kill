package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class GameOver extends FlxState {
    public function new(virusesKilled:Int = 0) {
        super();
        bgColor = FlxColor.BLUE;
        var text = new FlxText(20, 20, 0, "An error has occured. To continue: \n
Press Enter to return to the Start screen\nViruses Killed: " + virusesKilled, 16);
        text.font = "assets/fonts/vga.ttf";
        add(text);
        FlxG.sound.music.stop();
    }

    override function create() {
        super.create();
    }

    override function update(elapsed:Float) {
        super.update(elapsed);
        if (FlxG.keys.justPressed.ENTER) {
            FlxG.switchState(Start.new);
        }
    }
}