package dev.de812619.overlimit.gametest;

import net.fabricmc.fabric.api.gametest.v1.GameTest;
import net.minecraft.core.registries.Registries;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.MinecraftServer;
import net.minecraft.world.entity.EntityTypes;
import net.minecraft.world.entity.monster.zombie.Zombie;

import java.util.List;

/**
 * Over Limit の最小回帰テスト（ディメンション・主要関数・コマンド・Mobロードの疎通確認）。
 */
public class OverlimitGameTests {

	@GameTest
	public void bloodWorldRegistriesLoaded(GameTestHelper helper) {
		MinecraftServer server = helper.getLevel().getServer();
		var dimTypes = server.registryAccess().lookupOrThrow(Registries.DIMENSION_TYPE);
		var biomes = server.registryAccess().lookupOrThrow(Registries.BIOME);

		helper.assertTrue(
			dimTypes.containsKey(ResourceKey.create(Registries.DIMENSION_TYPE, Identifier.fromNamespaceAndPath("overlimit", "blood_world"))),
			"Expected overlimit:blood_world dimension_type to be registered"
		);
		helper.assertTrue(
			biomes.containsKey(ResourceKey.create(Registries.BIOME, Identifier.fromNamespaceAndPath("overlimit", "nether_wastes"))),
			"Expected overlimit:nether_wastes biome to be registered"
		);
		helper.succeed();
	}

	@GameTest
	public void coreDatapackFunctionsLoaded(GameTestHelper helper) {
		MinecraftServer server = helper.getLevel().getServer();
		List<String> required = List.of(
			"heat/query",
			"enchant/chain_bind/on_kill",
			"nether_overflow/netherize_column",
			"item/unlimited/armor_burst_royal"
		);
		for (String path : required) {
			Identifier id = Identifier.fromNamespaceAndPath("overlimit", path);
			helper.assertTrue(
				server.getFunctions().get(id).isPresent(),
				"Missing expected datapack function: " + id
			);
		}
		helper.succeed();
	}

	@GameTest
	public void overlimitCommandExecutes(GameTestHelper helper) {
		MinecraftServer server = helper.getLevel().getServer();
		server.getCommands().performPrefixedCommand(
			server.createCommandSourceStack().withSuppressedOutput(),
			"overlimit bm_count"
		);
		server.getCommands().performPrefixedCommand(
			server.createCommandSourceStack().withSuppressedOutput(),
			"overlimit event_mobs ow_alive"
		);
		helper.succeed();
	}

	@GameTest
	public void hostileMobLoadsAndTicksWithoutError(GameTestHelper helper) {
		Zombie zombie = helper.spawn(EntityTypes.ZOMBIE, 0, 1, 0);
		helper.runAfterDelay(2, () -> {
			helper.assertTrue(zombie.isAlive(), "Expected spawned zombie to remain alive");
			helper.succeed();
		});
	}
}
