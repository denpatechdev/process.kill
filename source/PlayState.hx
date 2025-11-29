package;

import Virus.VirusTools;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxInputText;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

class PlayState extends FlxState
{

	var nameWeight:Float = .5;
	var nameAffixWeight:Float = .3;
	var prefixNameSuffixWeight:Float = .2;
	var types:Array<String> = ["name", "prefix-name", "name-suffix", "prefix-name-suffix"];
	var weightMultiplier:Float = 1;
	var spawnTimeMultiplier:Float = 1;
	var spawnTime:Float = 5;
	var spawnTimeCounter:Float = 0;
	var lifetimeMultiplier:Float = 1;
	var lifetime:Float = 6.5;
	var canSpawn:Bool = true;

	var input:FlxInputText;
	
	var difficultyIncreaseThing = 6; // for every 6 viruses killed, the difficulty increases
	var virusTabBg:FlxSprite;
	var computerHealth:Float = 100;
	var computerHealthText:FlxInputText;
	var virusesKilledText:FlxInputText;

	override public function create()
	{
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
		computerHealthText = new FlxInputText(20, input.y + input.height + 16, FlxG.width / 2 - 40, "CPU Health: " + computerHealth, 16);
		computerHealthText.font = "assets/fonts/vga.ttf";
		add(computerHealthText);
		virusesKilledText = new FlxInputText(20, computerHealthText.y + computerHealthText.height + 8, FlxG.width / 2 - 40, "Viruses Killed: " + virusesKilled, 16);
		virusesKilledText.font = "assets/fonts/vga.ttf";
		add(virusesKilledText);
		VirusTools.parseVirusFile("assets/data/virus.txt");

		#if debug
		FlxG.watch.add(this, "nameWeight", "nameWeight");
		FlxG.watch.add(this, "nameAffixWeight", "nameAffixWeight");
		FlxG.watch.add(this, "prefixNameSuffixWeight", "prefixNameSuffixWeight");
		FlxG.watch.add(this, "spawnTime", "spawnTime");
		FlxG.watch.add(this, "lifetime", "lifetime");
		#end

		FlxG.sound.playMusic('assets/music/box_jump.ogg');
		
	}

	var viruses:Array<Virus> = [];
	var virusesKilled:Int = 0;
	var spawnTimeMax:Float = 5;

	override function update(elapsed:Float)
	{
		// #if !DEBUG
		input.startFocus();
		// #end
		spawnTimeCounter += elapsed;
		if (spawnTimeCounter > spawnTime) {
			spawnVirus();
			spawnTime = FlxG.random.float(0, spawnTimeMax);
			spawnTimeCounter = 0;
		}

		if (FlxG.keys.justPressed.ENTER) {
			var killedVirus = false;
			for (v in viruses) {
				if (v.virusName == input.text) {
					v.kill();
					viruses.remove(v);
					updateVirusPositions();
					input.backgroundColor = FlxColor.LIME;
					new FlxTimer().start(.2, _ -> {
						input.backgroundColor = FlxColor.WHITE;
					});
					killedVirus = true;
					virusesKilled += 1;
					FlxG.sound.play('assets/sounds/kill.wav');
				}
			}

			if (!killedVirus) {
				input.backgroundColor = FlxColor.RED;
				new FlxTimer().start(.2, _ -> {
					input.backgroundColor = FlxColor.WHITE;
				});
			}

			if (virusesKilled % (difficultyIncreaseThing * 2) == 0) {
				weightMultiplier += .5;
				spawnTimeMax -= .5;
				lifetime -= .5;
			}
			if (virusesKilled % difficultyIncreaseThing == 0) {
				nameWeight -= 0.05 * weightMultiplier;
				nameAffixWeight += 0.035 * weightMultiplier;
				prefixNameSuffixWeight += 0.015 * weightMultiplier;
			}

			input.text = "";
		}

		for (v in viruses) {
			if (v.timer > lifetime) {
				v.kill();
				viruses.remove(v);
				computerHealth -= 10;
				updateVirusPositions();
				FlxG.sound.play('assets/sounds/hurt.wav');
			}
		}

		computerHealthText.text = "CPU Health: " + computerHealth;
		virusesKilledText.text = "Viruses Killed: " + virusesKilled;

		if (computerHealth <= 0) {
			FlxG.switchState(() -> {
				return new GameOver(virusesKilled);
			});
		}

		super.update(elapsed);
	}

	function selectType() {
		return FlxG.random.getObject(types, [nameWeight, nameAffixWeight, nameAffixWeight, prefixNameSuffixWeight]);
	}

	final MAX_VIRUSES = 7;

	function spawnVirus() {
		if (viruses.length >= MAX_VIRUSES)
			return;
		var virus = new Virus(FlxG.width / 2 + FlxG.width / 4, 0, selectType());
		virus.x = virus.x - 16;
		if (viruses.length == 0) {
			virus.y = 40;
		} else {
			var prevVirus = viruses[viruses.length - 1];
			virus.y = prevVirus.text.y + prevVirus.text.height + 8;  
		}
		add(virus);
		viruses.push(virus);
	}

	function updateVirusPositions() {
		for (i in 0...viruses.length) {
			var virus = viruses[i];
			if (i == 0) {
				virus.y = 40;
			} else {
				var prevVirus = viruses[i - 1];
				virus.y = prevVirus.text.y + prevVirus.text.height + 8;
			}
		}
	}
}
