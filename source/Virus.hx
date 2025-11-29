package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import openfl.Assets;

class VirusTools {
    public static var virus_prefixes:Array<String> = [];
    public static var virus_names:Array<String> = [];
    public static var virus_suffixes:Array<String> = [];

    public static function parseVirusFile(path:String) {
        var contents = Assets.getText(path).split('\n');
        virus_prefixes = contents[0].split(' ');
        virus_prefixes.remove('');
        virus_names = contents[1].split(' ');
        virus_names.remove('');
        virus_suffixes = contents[2].split(' ');
        virus_suffixes.remove('');
    }
}

class Virus extends FlxSpriteGroup {
    public var virusName:String = "";
    public var sprite:FlxSprite;
    public var text:FlxText;
    public var timer:Float = 0;

    public function new(x, y, type:String) {
        super(x, y);
        while (virusName == "") {
            switch (type) {
                case 'name':
                    virusName = FlxG.random.getObject(VirusTools.virus_names);
                case 'prefix-name':
                    virusName = FlxG.random.getObject(VirusTools.virus_prefixes) + '_' + FlxG.random.getObject(VirusTools.virus_names);
                case 'name-suffix':
                    virusName = FlxG.random.getObject(VirusTools.virus_names) + '_' + FlxG.random.getObject(VirusTools.virus_suffixes);
                case 'prefix-name-suffix':
                    virusName = FlxG.random.getObject(VirusTools.virus_prefixes) + '_' + FlxG.random.getObject(VirusTools.virus_names) + '_' + FlxG.random.getObject(VirusTools.virus_suffixes);
            }
        }

        sprite = new FlxSprite().loadGraphic("assets/images/virus.png");
        sprite.scale.set(2, 2);
        sprite.updateHitbox();
        sprite.color = FlxG.random.color();
        text = new FlxText(sprite.x, sprite.y+sprite.height+4, 0, virusName, 16);
        text.font = "assets/fonts/vga.ttf";
        text.color = FlxColor.BLACK;
        text.x -= text.width / 2;
        add(sprite);
        add(text);
    }

    override function update(elapsed:Float) {
        timer += elapsed;
        super.update(elapsed);
    }
}