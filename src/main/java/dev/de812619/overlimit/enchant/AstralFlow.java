package dev.de812619.overlimit.enchant;


import dev.de812619.overlimit.combat.HotTick;
import net.fabricmc.fabric.api.entity.event.v1.ServerLivingEntityEvents;
import net.minecraft.resources.Identifier;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.EquipmentSlot;
import net.minecraft.world.entity.LivingEntity;

public final class AstralFlow {
	private static final Identifier ENCHANT_ID =
		Identifier.fromNamespaceAndPath("overlimit", "astral_flow");

	private AstralFlow() {
	}

	public static void register() {
		ServerLivingEntityEvents.ALLOW_DAMAGE.register(AstralFlow::onDamage);
	}

	private static boolean onDamage(LivingEntity entity, net.minecraft.world.damagesource.DamageSource source, float amount) {
		if (!(entity instanceof ServerPlayer player)) return true;
		if (!player.isCrouching()) return true;

		if (!SkyWalk.hasEnchant(player.getItemBySlot(EquipmentSlot.CHEST), ENCHANT_ID)) return true;

		if (!(player.level() instanceof ServerLevel serverLevel)) return true;
		MinecraftServer server = serverLevel.getServer();
		HotTick.run(server, player, "enchant/astral_flow/do_drain");

		return true;
	}
}
