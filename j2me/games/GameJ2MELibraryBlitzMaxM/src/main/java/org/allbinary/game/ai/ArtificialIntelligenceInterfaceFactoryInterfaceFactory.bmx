' Generated Code Do Not Modify
' package org.allbinary.game.ai
' juses BasicArrayListUtil BasicArrayList BasicArrayListD BasicAI JInteger ArtificialIntelligenceInterfaceFactoryInterface ABHashtable

Type ArtificialIntelligenceInterfaceFactoryInterfaceFactory Extends JObject
    Field list_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        Self.list_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_t = BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method

    Method jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory:ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        Self.jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        Return Self
    End Method
    

    Method clear()
        Self.list_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method getInstanceFromCollection:ArtificialIntelligenceInterfaceFactoryInterface(hashtable:ABHashtable)
        Local typeInteger:JInteger = JInteger(hashtable.get(BasicAI_S.jc().ID))
        Local type_:Int = typeInteger.intValue()
        Local artificialIntelligenceInterfaceFactoryInterface_l:ArtificialIntelligenceInterfaceFactoryInterface = ArtificialIntelligenceInterfaceFactoryInterface(Self.list_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_t.objectArray[type_ - 1])
        Return artificialIntelligenceInterfaceFactoryInterface_l
    End Method
    

    Method add(artificialIntelligenceInterfaceFactoryInterface_l:ArtificialIntelligenceInterfaceFactoryInterface)
        Self.list_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_t.add(artificialIntelligenceInterfaceFactoryInterface_l)
    End Method
End Type

Type ArtificialIntelligenceInterfaceFactoryInterfaceFactory_S
    Global jinst:ArtificialIntelligenceInterfaceFactoryInterfaceFactory_S
    Field SINGLETON:ArtificialIntelligenceInterfaceFactoryInterfaceFactory

    Function jc:ArtificialIntelligenceInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
    End Method
    

    Function getInstance:ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        Return ArtificialIntelligenceInterfaceFactoryInterfaceFactory_S.jc().SINGLETON
    End Function
End Type

