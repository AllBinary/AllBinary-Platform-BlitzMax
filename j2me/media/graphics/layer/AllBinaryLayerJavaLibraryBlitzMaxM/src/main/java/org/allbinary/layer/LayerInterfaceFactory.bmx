' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LogUtil BasicArrayListUtil BasicArrayList BasicArrayListD CommonStrings StringMaker StringUtil ABLayer JInteger LayerInterfaceFactoryInterface AllBinaryLayer ABHashtable Exception

Type LayerInterfaceFactory Extends JObject
    Field logUtil_t:LogUtil
    Field list_LayerInterfaceFactory_t:BasicArrayList
    Field HASHTABLE_LABEL_LayerInterfaceFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_LayerInterfaceFactory_t = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.HASHTABLE_LABEL_LayerInterfaceFactory = "Hashtable: "
    End Method

    Method jinit_LayerInterfaceFactory:LayerInterfaceFactory()
        Self.jfields_LayerInterfaceFactory()
        Return Self
    End Method
    

    Method init()
        Self.list_LayerInterfaceFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method getNexInstance:AllBinaryLayer(hashtable:ABHashtable, x:Int, y:Int, z:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.HASHTABLE_LABEL_LayerInterfaceFactory).append(StringUtil_S.getInstance().toString(hashtable)).toString(), Self, commonStrings_l.GET_INSTANCE)
        Local typeInteger:JInteger = JInteger(hashtable.get(ABLayer_S.jc().ID))
        Local layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface = LayerInterfaceFactoryInterface(JR.agetO(Self.list_LayerInterfaceFactory_t.objectArray, typeInteger.intValue() - 1))
        Return layerInterfaceFactoryInterface_l.getNextInstance(hashtable, x, y, z)
    End Method
    

    Method add(layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface)
        Self.list_LayerInterfaceFactory_t.add(layerInterfaceFactoryInterface_l)
    End Method
End Type

Type LayerInterfaceFactory_S
    Global jinst:LayerInterfaceFactory_S
    Field SINGLETON:LayerInterfaceFactory

    Function jc:LayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New LayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New LayerInterfaceFactory.jinit_LayerInterfaceFactory()
    End Method
    

    Function getInstance:LayerInterfaceFactory()
        Return LayerInterfaceFactory_S.jc().SINGLETON
    End Function
End Type

