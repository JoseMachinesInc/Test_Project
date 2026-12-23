package states;

import engine.services.Print;
import engine.system.Controls;
import engine.system.Music;
import engine.utils.BPMManager;
import engine.utils.Paths;
import engine.utils.SwitchState;
import flixel.FlxCamera.FlxCameraFollowStyle;
import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;

/**
	Menú Principal del juego, es lo más simple del mundo... ahh.
**/
class MainMenuState extends FlxTransitionableState
{
	var menus:Array<String> = ["Play", "Options", "Exit"];
	var curMenus:FlxTypedGroup<FlxText>;
	var curSelected = 0;

	var camPoint:FlxObject;

	/**If less number, more smooth camera**/
	var curCameraLERP:Float = 0.25;

	var aSimplyText:FlxText;

	var canScroll:Bool = true;

	var confirmedButton:Bool = false;

	override public function new()
	{
		super();
	}

	override public function create()
	{
		super.create();

		FlxG.stage.color = 0xFFFF7300;

		confirmedButton = false;

		curMenus = new FlxTypedGroup<FlxText>();
		add(curMenus);
		camPoint = new FlxObject(FlxG.width / 2, FlxG.height / 2, 1, 1);
		add(camPoint);

		camPoint.visible = false;

		camera.follow(camPoint, FlxCameraFollowStyle.LOCKON, curCameraLERP);

		//var bg:FlxSprite = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.fromString("0xFFFF7300"));
		var bg:FlxSprite = new FlxSprite(0, 0).loadGraphic(Paths.getImage("MainMenu/MyFirstBG-MadeInPaint3D_NoColor.png"));
		bg.color = 0xFFFF7300;
		bg.scrollFactor.set(0, 0.1);
		bg.setGraphicSize(FlxG.width * Settings.bgSizeMultiplier, FlxG.height * Settings.bgSizeMultiplier);
		bg.updateHitbox();//Esto es para que pueda centrarse bien después.
		bg.screenCenter(X);
		add(bg);//Se me olvidaba esto xd.

		if (!Music.playing)
		{
			Music.load(Paths.getMusic("MainMenu/" + Settings.mainMenuMusicName));
			Music.play();

			BPMManager.setBPM(90); // por ejemplo, 150 BPM
			BPMManager.bindMusic(Music.currentMusic);
    		//trace("Un beat dura: " + BPMManager.crochet + " ms");
		}

		for (i in 0...menus.length) {
			var yTextOffset:Int = 150;
			var fontSize:Int = 46;

			var myText:FlxText = new FlxText(FlxG.width / 2, FlxG.height / 2, 0, menus[i], fontSize, true);
			myText.setFormat("_sans", fontSize, FlxColor.WHITE, CENTER, OUTLINE, FlxColor.BLACK, true);
			myText.bold = false;
			myText.updateHitbox();
			myText.setPosition(FlxG.width / 2, FlxG.height / 2);
			if (i > 0)
			{
				myText.setPosition(FlxG.width / 2, FlxG.height / 2 + yTextOffset * i);
			}
			myText.ID = i;
			myText.screenCenter(X);
			myText.scrollFactor.set(0, 1);
			add(myText);
			curMenus.add(myText);

			//Print.create("Created: " + curMenus.length + " Instances of menuTexts");
		}

		aSimplyText = new FlxText(0, 50, 0, "Main Menu", 12, true);
		aSimplyText.scrollFactor.set(0, 0.15);
		add(aSimplyText);

		changeMenu(0);

		canScroll = true;
	}

	function selectMenu() {
		var zx = menus[curSelected].toLowerCase();

		var jmMenu = curMenus.members[curSelected];

		canScroll = false;
		confirmedButton = true;

		FlxFlicker.flicker(jmMenu, 1, 0.1, false, true, function(flicker:FlxFlicker)
		{
			switch (zx)
			{
				default:
					SwitchState.call(new MainMenuState());
				case "play":
					// SwitchState.call(new PlayState());
				case "options":
					// SwitchState.call(new OptionsMenuState());
				case "exit":
					// SwitchState.call(new TitleState());
			}
		});
	}

	function changeMenu(curNum:Int = 0) {
		if (!canScroll)
		{
			return;
		}

		curSelected += curNum;

		if (curSelected >= menus.length) {
			curSelected = 0;
		}

		if (curSelected < 0) {
			curSelected = menus.length - 1;
		}

		var zx2 = curMenus.members[curSelected];
		//Print.create(zx2);

		camPoint.setPosition(FlxG.width / 2, zx2.y);

		//Porfin puedo hacer esto!!.

		camera.follow(camPoint, FlxCameraFollowStyle.LOCKON, curCameraLERP);

		for (i in 0...curMenus.length)
		{
			var myMenu1 = curMenus.members[i];

			if (myMenu1.ID == curSelected)
			{
				myMenu1.bold = true;
				myMenu1.color = 0x0077FF;
			}
			else
			{
				myMenu1.bold = false;
				myMenu1.color = 0xFFFFFF;
			}
		}
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.mouse.wheel > 0)
		{
			changeMenu(-1);
		}

		if (FlxG.mouse.wheel < 0)
		{
			changeMenu(-1);
		}

		if (canScroll)
		{
			if (Controls.justPressed("up"))
			{
				changeMenu(-1);
			}

			if (Controls.justPressed("down"))
			{
				changeMenu(1);
			}
		}

		if (Controls.justPressed("accept"))
		{
			selectMenu();
		}

		if (Controls.justPressed("back"))
		{
			// SwitchState.call(new TitleState());
		}

		if (Controls.justPressed("fullscreen")) {FlxG.fullscreen = !FlxG.fullscreen;}

		if (Controls.justPressed("debug1"))
		{
			// SwitchState.call(new SecretState());
		}
	}
}
