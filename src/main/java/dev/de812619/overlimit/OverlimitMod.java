package dev.de812619.overlimit;


import dev.de812619.overlimit.combat.Attrition;
import dev.de812619.overlimit.combat.HotTick;
import dev.de812619.overlimit.combat.PlayerPulse;
import dev.de812619.overlimit.combat.Scores;
import dev.de812619.overlimit.command.OverlimitCommands;
import dev.de812619.overlimit.enchant.AstralFlow;
import dev.de812619.overlimit.enchant.Berserker;
import dev.de812619.overlimit.enchant.CatFoot;
import dev.de812619.overlimit.enchant.Clairvoyance;
import dev.de812619.overlimit.enchant.HyperDig;
import dev.de812619.overlimit.enchant.LightGravity;
import dev.de812619.overlimit.enchant.PlayerHeal;
import dev.de812619.overlimit.enchant.SkyWalk;
import dev.de812619.overlimit.event.MobRank;
import dev.de812619.overlimit.event.NetherizeRows;
import dev.de812619.overlimit.event.PortalGate;
import dev.de812619.overlimit.trim.TrimArmor;
import dev.de812619.overlimit.trim.TrimGold;
import dev.de812619.overlimit.trim.TrimQuartz;
import dev.de812619.overlimit.trim.TrimResin;
import dev.de812619.overlimit.world.BloodWorldWeather;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerEntityEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.resource.v1.pack.PackActivationType;
import net.fabricmc.fabric.impl.resource.ResourceLoaderImpl;
import net.fabricmc.loader.api.FabricLoader;
import net.minecraft.network.chat.Component;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.Level;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public final class OverlimitMod implements ModInitializer {
	public static final String MOD_ID = "overlimit";
	public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

	private static final ResourceKey<Level> BLOOD_WORLD = ResourceKey.create(
		Registries.DIMENSION,
		Identifier.fromNamespaceAndPath("overlimit", "blood_world")
	);

	private static final String DNT_MOD_ID = "mr_dungeons_andtaverns";

	public static boolean blockMonsterSpawns(ServerLevel level) {
		MinecraftServer server = level.getServer();
		ResourceKey<Level> dimension = level.dimension();
		if (dimension == Level.OVERWORLD) {
			return Scores.get(server, "#bm_active") == 1;
		}
		if (dimension == BLOOD_WORLD) {
			return Scores.get(server, "#bw_active") == 1;
		}
		return false;
	}

	@Override
	public void onInitialize() {
		registerDntBonusPack();
		ServerEntityEvents.ENTITY_LOAD.register(HotTick::onLoad);
		ServerEntityEvents.ENTITY_LOAD.register(MobRank::onLoad);
		ServerEntityEvents.ENTITY_UNLOAD.register(HotTick::onUnload);
		ServerEntityEvents.ENTITY_UNLOAD.register(MobRank::onUnload);
		ServerTickEvents.END_SERVER_TICK.register(MobRank::onEndTick);
		ServerTickEvents.END_SERVER_TICK.register(HotTick::onEndTick);
		ServerTickEvents.END_SERVER_TICK.register(NetherizeRows::onEndTick);
		ServerLifecycleEvents.SERVER_STOPPED.register(server -> {
			HotTick.clear();
			MobRank.clear();
		});
		SkyWalk.register();
		Berserker.register();
		LightGravity.register();
		HyperDig.register();
		AstralFlow.register();
		CatFoot.register();
		PlayerHeal.register();
		TrimQuartz.register();
		TrimResin.register();
		TrimGold.register();
		TrimArmor.register();
		Clairvoyance.register();
		PlayerPulse.register();
		Attrition.register();
		BloodWorldWeather.register();
		PortalGate.register();
		OverlimitCommands.register();
		LOGGER.info("Overlimit initialized");
	}

	private static void registerDntBonusPack() {
		if (!FabricLoader.getInstance().isModLoaded(DNT_MOD_ID)) {
			LOGGER.info("Dungeons and Taverns is not loaded; DnT chest bonus pack stays off");
			return;
		}
		boolean registered = FabricLoader.getInstance().getModContainer(MOD_ID).map(container ->
			ResourceLoaderImpl.registerBuiltinPack(
				Identifier.fromNamespaceAndPath(MOD_ID, "dnt"),
				"resourcepacks/dnt",
				container,
				Component.literal("Over Limit (Dungeons and Taverns)"),
				PackActivationType.ALWAYS_ENABLED
			)
		).orElse(false);
		if (registered) {
			LOGGER.info("Registered DnT chest bonus pack");
		} else {
			LOGGER.warn("Failed to register DnT chest bonus pack");
		}
	}
}
