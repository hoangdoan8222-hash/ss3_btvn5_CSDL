INSERT INTO CART_ITEMS (CartID, ProductID, Quantity, AddedDate)
VALUES (@CartID, @ProductID, @Quantity, NOW())
ON DUPLICATE KEY UPDATE
    Quantity = Quantity + VALUES(Quantity),
    AddedDate = NOW();

SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE CartID = @CartID;

UPDATE CART_ITEMS
SET Quantity = @Quantity
WHERE CartID = @CartID AND ProductID = @ProductID
  AND @Quantity > 0;

DELETE FROM CART_ITEMS
WHERE CartID = @CartID AND ProductID = @ProductID;