package com.mysoft.electronic.service;

import com.mysoft.electronic.pojo.Item;

import java.util.List;

public interface ItemService {

    List<Item> getItems(String itemType);
}
