package engine.services;
/*
import hxdiscord_rpc.Discord;
import hxdiscord_rpc.Types;
import sys.thread.Thread;

class DiscordRPC {
    public static function init():Void {
        // Initialize Discord Rich Presence
        Sys.println('Initializing Discord RPC...');

        final handlers:DiscordEventHandlers = new DiscordEventHandlers();
		handlers.ready = cpp.Function.fromStaticFunction(onReady);
		handlers.disconnected = cpp.Function.fromStaticFunction(onDisconnected);
		handlers.errored = cpp.Function.fromStaticFunction(onError);
		Discord.Initialize("345229890980937739", cpp.RawPointer.addressOf(handlers), false, null);

        Thread.create(function():Void
		{
			while (true)
			{
				#if DISCORD_DISABLE_IO_THREAD
				Discord.UpdateConnection();
				#end

				Discord.RunCallbacks();

				Sys.sleep(2);
			}
		});
    }

    public static function updatePresence(details:String, state:String):Void {
        // Update the presence with the given details and state
        final presence:DiscordRichPresence = new DiscordRichPresence();
        presence.details = details;
        presence.state = state;

        Discord.UpdatePresence(cpp.RawConstPointer.addressOf(presence));
    }

    private static function onReady(request:cpp.RawConstPointer<DiscordUser>):Void
	{
		final username:String = request[0].username;
		final globalName:String = request[0].username;
		final discriminator:Int = Std.parseInt(request[0].discriminator);

		if (discriminator != 0)
			Sys.println('Discord: Connected to user ${username}#${discriminator} ($globalName)');
		else
			Sys.println('Discord: Connected to user @${username} ($globalName)');

		final discordPresence:DiscordRichPresence = new DiscordRichPresence();
        discordPresence.type = DiscordActivityType_Playing;
		discordPresence.state = "Playing JM Platformer 1";
		discordPresence.details = "Initializing game...";
		discordPresence.largeImageKey = "canary-large";
		discordPresence.smallImageKey = "ptb-small";

		Discord.UpdatePresence(cpp.RawConstPointer.addressOf(discordPresence));
	}

    public static function shutdown():Void {
        // Shutdown the Discord Rich Presence
        Discord.Shutdown();

        Sys.println('Shutting down Discord RPC...');
    }

    	private static function onDisconnected(errorCode:Int, message:cpp.ConstCharStar):Void
	{
		Sys.println('Discord: Disconnected ($errorCode:$message)');
	}

	private static function onError(errorCode:Int, message:cpp.ConstCharStar):Void
	{
		Sys.println('Discord: Error ($errorCode:$message)');
	}
}
*/	