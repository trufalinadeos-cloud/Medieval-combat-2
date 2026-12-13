package com.medievalcombat.gametest;

import com.medievalcombat.MedievalCombat;
import com.medievalcombat.registry.ModItems;
import net.minecraft.gametest.framework.GameTest;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraftforge.gametest.GameTestHolder;
import net.minecraftforge.gametest.PrefixGameTestTemplate;

@GameTestHolder(MedievalCombat.MOD_ID)
public final class ModRegistryGameTests {
    private ModRegistryGameTests() {
    }

    @PrefixGameTestTemplate(false)
    @GameTest(template = "empty", templateNamespace = MedievalCombat.MOD_ID)
    public static void testTestItemRegistered(GameTestHelper helper) {
        if (ModItems.TEST_ITEM.isPresent()) {
            helper.succeed();
        } else {
            helper.fail("The test item was not registered.");
        }
    }
}
