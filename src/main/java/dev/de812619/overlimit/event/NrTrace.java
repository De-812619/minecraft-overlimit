package dev.de812619.overlimit.event;


import dev.de812619.overlimit.OverlimitMod;
import dev.de812619.overlimit.combat.Scores;
import com.mojang.brigadier.context.CommandContext;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.core.BlockPos;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.Entity;

public final class NrTrace {
	private NrTrace() {
	}

	public static int trace(CommandContext<CommandSourceStack> ctx) {
		MinecraftServer server = ctx.getSource().getServer();
		int xfer = take(server, "#nr_dbg_xfer");
		int pause = take(server, "#nr_dbg_pause");
		int pulse = take(server, "#nr_dbg_pulse");
		int tries = take(server, "#nr_dbg_try");
		int ok = take(server, "#nr_dbg_ok");
		int miss = take(server, "#nr_dbg_miss");
		int cap = take(server, "#nr_dbg_cap");
		int budget = take(server, "#nr_dbg_budget");
		OverlimitMod.LOGGER.info(
			"NR trace combat={} paused={} phase={} xfer={} pause={} pulse={} try={} ok={} miss={} cap={} budget={} alive={}/{} ghast={} spawned={}/{} pred={} tag={} core={}",
			Scores.get(server, "#nr_combat"),
			Scores.get(server, "#nr_paused"),
			Scores.get(server, "#nr_phase"),
			xfer,
			pause,
			pulse,
			tries,
			ok,
			miss,
			cap,
			budget,
			Scores.get(server, "#nr_alive"),
			Scores.get(server, "#nr_cap"),
			Scores.get(server, "#nr_ghast_alive"),
			Scores.get(server, "#nr_spawned"),
			Scores.get(server, "#nr_budget"),
			Scores.get(server, "#nr_dbg_pred"),
			Scores.get(server, "#nr_dbg_tag"),
			cores(server)
		);
		return 1;
	}

	public static int marked(CommandContext<CommandSourceStack> ctx) {
		return logEntity(ctx, "NR spawn");
	}

	public static int foreign(CommandContext<CommandSourceStack> ctx) {
		return logEntity(ctx, "NR drop");
	}

	public static int far(CommandContext<CommandSourceStack> ctx) {
		return logEntity(ctx, "NR far");
	}

	private static int logEntity(CommandContext<CommandSourceStack> ctx, String label) {
		Entity entity = ctx.getSource().getEntity();
		if (entity == null) {
			return 0;
		}
		BlockPos pos = entity.blockPosition();
		OverlimitMod.LOGGER.info(
			"{} {} at {},{},{} dim={}",
			label,
			entity.getType().getDescriptionId(),
			pos.getX(),
			pos.getY(),
			pos.getZ(),
			entity.level().dimension().identifier()
		);
		return 1;
	}

	private static String cores(MinecraftServer server) {
		StringBuilder line = new StringBuilder();
		for (ServerPlayer player : server.getPlayerList().getPlayers()) {
			if (!player.entityTags().contains("overlimit.nr_core")) {
				continue;
			}
			if (!line.isEmpty()) {
				line.append(';');
			}
			BlockPos pos = player.blockPosition();
			line.append(player.getScoreboardName())
				.append(' ')
				.append(player.level().dimension().identifier())
				.append(' ')
				.append(player.gameMode.getGameModeForPlayer())
				.append(' ')
				.append(pos.getX()).append(',').append(pos.getY()).append(',').append(pos.getZ())
				.append(player.entityTags().contains("overlimit.in_nether") ? " tag" : " notag");
		}
		return line.isEmpty() ? "-" : line.toString();
	}

	private static int take(MinecraftServer server, String holder) {
		int value = Scores.get(server, holder);
		Scores.set(server, holder, 0);
		return value;
	}
}
