using my.shop as db from '../db/schema';
using V_MANAGERSALES from '../db/schema';

service ShopService {
    @readonly entity V_ManagerSales as projection on V_MANAGERSALES;
    entity Products  as projection on db.Products;
    entity Customers as projection on db.Customers;
    entity Agents    as projection on db.Agents;
    entity Orders    as projection on db.Orders;
}
