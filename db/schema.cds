// namespace my.shop;

using {
    cuid,
    managed
} from '@sap/cds/common';

context my.shop {

    entity Products : cuid, managed {
        name        : String(100);
        description : String(255);
        price       : Decimal(15, 2);
        stock       : Integer;
    }

    entity Customers : cuid, managed {
        firstName : String(100);
        lastName  : String(100);
        email     : String(255);
        city      : String(100);
    }

    entity Agents : cuid, managed {
        firstName : String(100);
        lastName  : String(100);
        email     : String(255);
        area      : String(100);

        // Responsabile dell'agente
        manager   : Association to Agents;
    }

    entity Orders : cuid, managed {
        orderDate   : Date;

        customer    : Association to Customers;
        agent       : Association to Agents;
        product     : Association to Products;

        quantity    : Integer default 1;

        totalAmount : Decimal(15, 2);

        status      : String enum {
            NEW;
            APPROVED;
            SHIPPED;
            CLOSED;
            CANCELLED;
        };
    }
}

@cds.persistence.exists
@cds.persistence.calcview
entity V_MANAGERSALES {
    key TOTALAMOUNT : Decimal(15) @title: 'TOTALAMOUNT: TOTALAMOUNT';
        FIRSTNAME   : String(100) @title: 'FIRSTNAME: FIRSTNAME';
        LASTNAME    : String(100) @title: 'LASTNAME: LASTNAME';
}
