' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.basket
' juses BasicArrayListD BasicArrayList JBoolean Item JFloat JInteger HashSet Set BasketData Node ItemView Document Exception

Type BasketReview Extends JObject
    Field items:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasketReview()
        Self.items = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasketReview:BasketReview()
        Self.jfields_BasketReview()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method addItem(item_l:Item)
        Self.items.add(item_l)
    End Method
    

    Method getItems:BasicArrayList()
        Return Self.items
    End Method
    

    Method removeItem(id:String)
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local item_l:Item = Item(itemArray[index])
            If (item_l.getId()).Compare(id) = 0 Then
                Self.items.remove(item_l)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method adjustItem(id:String, num:String)
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local item_l:Item = Item(itemArray[index])
            If (item_l.getId()).Compare(id) = 0 Then
                item_l.setNumber(num)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getTotalWeight:String()
        Local weightFloat:Float = 0.0:Float
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local item_l:Item = Item(itemArray[index])
            weightFloat :+ New JFloat.jinit_JFloat(item_l.getWeight()).floatValue()
                index :+ 1
            Wend
        End If
        Return New JFloat.jinit_JFloat(weightFloat).toString()
    End Method
    

    Method getNumberOfItems:JInteger()
        Return New JInteger.jinit_JInteger(Self.items.size())
    End Method
    

    Method getIds:Set()
        Local idSet:HashSet = New HashSet.jinit_HashSet()
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local item_l:Item = Item(itemArray[index])
            idSet.add(item_l.getId())
                index :+ 1
            Wend
        End If
        Return Set(idSet)
    End Method
    

    Method getNumberOf:JInteger(id:String)
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local item_l:Item = Item(itemArray[index])
            If (item_l.getId()).Compare(id) = 0 Then
                Return New JInteger.jinit_JInteger(item_l.getNumber())
            End If
                index :+ 1
            Wend
        End If
        Return New JInteger.jinit_JInteger(0)
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(BasketData_S.jc().BASKET)
        Local itemArray:Object[] = Self.items.toArray()
        Local size:Int = itemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            Local item_l:Item = Item(itemArray[index])
            node_l.appendChild(New ItemView.jinit_ItemView(item_l, New BasicArrayListD.jinit_BasicArrayListD()).toXmlNode(document_l))
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type BasketReview_S
    Global jinst:BasketReview_S

    Function jc:BasketReview_S()
        If jinst = Null Then
            jinst = New BasketReview_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

