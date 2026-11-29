' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses DomNodeInterface LogUtil CommonStrings BasicItemData ItemInterface BasicArrayList LogConfigTypes LogConfigTypeFactory HashMap StringUtil Set Node ModDomHelper Document Exception

Type BasicItemView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field basicItemData_t:BasicItemData
    Field itemInterface_BasicItemView_t:ItemInterface
    Field vector_BasicItemView:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicItemView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_BasicItemView:BasicItemView(itemInterface_l:ItemInterface, vector:BasicArrayList)
        Self.jfields_BasicItemView()
        Self.itemInterface_BasicItemView_t = itemInterface_l
        Self.vector_BasicItemView = vector
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toXmlNode")
        End If
        Local hashMap_l:HashMap = Self.itemInterface_BasicItemView_t.toHashMap()
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        hashMap_l.put(Self.basicItemData_t.IMAGE, EMPTY_STRING)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local keySet:Set = hashMap_l.keySet()
        Local node_l:Node = document_l.createElement(Self.basicItemData_t.ITEM)
        Local nameArray:Object[] = keySet.toArray()
        Local size2:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size2
            Local name:String = String(nameArray[index])
            Local value:String = String(hashMap_l.get(name))
            value = stringUtil_l.getNonNull(value)
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                index :+ 1
            Wend
        End If
        Local totalNode:Node = ModDomHelper_S.createNameValueNodes(document_l, Self.basicItemData_t.TOTAL, Self.itemInterface_BasicItemView_t.getTotal().toString())
        node_l.appendChild(totalNode)
        Local size:Int = Self.vector_BasicItemView.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(Self.vector_BasicItemView.get(index))
            Local customNode:Node = domNodeInterface_l.toXmlNode(document_l)
            node_l.appendChild(customNode)
                index :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method view:String()
        Return ""
    End Method
End Type

Type BasicItemView_S
    Global jinst:BasicItemView_S

    Function jc:BasicItemView_S()
        If jinst = Null Then
            jinst = New BasicItemView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

