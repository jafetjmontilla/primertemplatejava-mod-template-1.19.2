package com.primertemplatejava.item;

import com.primertemplatejava.PrimerTemplateJavaMod;
import net.fabricmc.fabric.api.item.v1.FabricItemSettings;
import net.minecraft.item.Item;
import net.minecraft.util.Identifier;
import net.minecraft.util.registry.Registry;

public class ModItems {

  // Definir nuestro item
  public static final Item CRISTAL_MAGICO = registerItem("cristal_magico",
      new Item(new FabricItemSettings()));

  // Método para registrar items
  private static Item registerItem(String name, Item item) {
    return Registry.register(Registry.ITEM, new Identifier(PrimerTemplateJavaMod.MOD_ID, name), item);
  }

  // Método para registrar todos los items (se llama desde el mod principal)
  public static void registerModItems() {
    PrimerTemplateJavaMod.LOGGER.info("Registrando items para " + PrimerTemplateJavaMod.MOD_ID);
  }
}
