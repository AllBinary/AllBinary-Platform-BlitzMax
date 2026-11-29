' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses OrderItemInterface BasicArrayList HashMap Set ItemData Node BasicItemView StringUtil ModDomHelper StreetAddressData Document Exception

Type ItemView Extends JObject
    Field itemInterface_ItemView:OrderItemInterface
    Field vector_ItemView:BasicArrayList
    

    Method jinit_ItemView:ItemView(itemInterface:OrderItemInterface, vector:BasicArrayList)
        Self.itemInterface_ItemView = itemInterface
        Self.vector_ItemView = vector
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.itemInterface_ItemView.toHashMap()
        Local keySet:Set = hashMap_l.keySet()
        Local node_l:Node = document_l.createElement(ItemData_S.jc().ITEM)
        Local basicItemView_l:BasicItemView = New BasicItemView.jinit_BasicItemView(Self.itemInterface_ItemView, Self.vector_ItemView)
        node_l.appendChild(basicItemView_l.toXmlNode(document_l))
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local nameArray:Object[] = keySet.toArray()
        Local size:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local name:String = String(nameArray[index])
            Local value:String = String(hashMap_l.get(name))
            value = stringUtil_l.getNonNull(value)
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                index :+ 1
            Wend
        End If
        Local shippingAddressNode:Node = document_l.createElement(StreetAddressData_S.jc().NAME)
        shippingAddressNode.appendChild(Self.itemInterface_ItemView.getShippingAddress().toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type ItemView_S
    Global jinst:ItemView_S

    Function jc:ItemView_S()
        If jinst = Null Then
            jinst = New ItemView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

