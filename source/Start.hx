package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxInputText;
import flixel.text.FlxText;
import flixel.util.FlxColor;

class Start extends FlxState {
    public function new() {
        super();
    }

    var nameWeight:Float = .5;
	var nameAffixWeight:Float = .3;
	var prefixNameSuffixWeight:Float = .2;
	var types:Array<String> = ["name", "prefix-name", "name-suffix", "prefix-name-suffix"];
	var weightMultiplier:Float = 1;
	var spawnTimeMultiplier:Float = 1;
	var spawnTime:Float = 5;
	var spawnTimeCounter:Float = 0;
	var lifetimeMultiplier:Float = 1;
	var lifetime:Float = 7;
	var canSpawn:Bool = true;

    var virusTabText:FlxText;

	var input:FlxInputText;
	
	var difficultyIncreaseThing = 10; // for every 10 viruses killed, the difficulty increases
	var virusTabBg:FlxSprite;
	var computerHealthText:FlxInputText;
	var virusesKilledText:FlxInputText;

	override public function create()
	{
        FlxG.mouse.enabled = false;
        FlxG.mouse.visible = false;
		bgColor = FlxColor.GRAY;
		virusTabBg = new FlxSprite(FlxG.width / 2, 0).makeGraphic(Math.ceil(FlxG.width / 2), FlxG.height);
		add(virusTabBg);
		var virusTabText:FlxText = new FlxText(0, 0, 0, "Viruses", 16);
		virusTabText.font = "assets/fonts/vga.ttf";
		virusTabText.y = 4;
		virusTabText.x = FlxG.width / 2 + FlxG.width / 4 - virusTabText.width / 2;
		virusTabText.color = FlxColor.BLACK;
		add(virusTabText); 
		input = new FlxInputText(20, 20, FlxG.width / 2 - 40, "", 16);
		input.font = "assets/fonts/vga.ttf";
		super.create();
		add(input);
		computerHealthText = new FlxInputText(20, input.y + input.height + 16, FlxG.width / 2 - 40, "Type 'start' to play", 16);
		computerHealthText.font = "assets/fonts/vga.ttf";
		add(computerHealthText);
		virusesKilledText = new FlxInputText(20, computerHealthText.y + computerHealthText.height + 8, FlxG.width / 2 - 40, "For Devs That Jam #20", 16);
		virusesKilledText.font = "assets/fonts/vga.ttf";
		add(virusesKilledText);
        FlxG.sound.playMusic('assets/music/puzzle_pieces.ogg');
	}

    override function update(elapsed:Float) {
        input.startFocus();
        if (FlxG.keys.justPressed.ENTER && input.text == 'start') {
            FlxG.switchState(PlayState.new);
        } else if (FlxG.keys.justPressed.ENTER && input.text == 'die') {
            FlxG.switchState(() -> {
                return new GameOver();
            });
        }
        super.update(elapsed);
    }
}