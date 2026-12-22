' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses LogUtil BasicArrayListUtil BasicArrayList BasicArrayListD CountedPickedUpLayerInterfaceFactoryPool CountedPickedUpLayerInterfaceFactory CountedLayerInterfaceFactoryPart StringMaker CommonStrings PartInterface Exception

Type MakeCountedPartsSingletonArrayFactory Extends JObject
    Field logUtil_t:LogUtil
    Field list_MakeCountedPartsSingletonArrayFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MakeCountedPartsSingletonArrayFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_MakeCountedPartsSingletonArrayFactory_t = BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method

    Method jinit_MakeCountedPartsSingletonArrayFactory:MakeCountedPartsSingletonArrayFactory()
        Self.jfields_MakeCountedPartsSingletonArrayFactory()
        Return Self
    End Method
    

    Method getUpdated:PartInterface[](partInterfaceArray:PartInterface[])
        Self.list_MakeCountedPartsSingletonArrayFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < partInterfaceArray.Length
            Self.list_MakeCountedPartsSingletonArrayFactory_t.add(partInterfaceArray[index])
                index :+ 1
            Wend
        End If
        Local countedBasicArrayList:BasicArrayList = CountedPickedUpLayerInterfaceFactoryPool_S.getInstance().getList()
        Local layerInterfaceFactoryInterface:CountedPickedUpLayerInterfaceFactory
        Local size:Int = countedBasicArrayList.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            layerInterfaceFactoryInterface = jcast_MakeCountedPartsSingletonArrayFactory_countedpickeduplayerinterfacefactory(countedBasicArrayList.objectArray[index])
            Self.list_MakeCountedPartsSingletonArrayFactory_t.add(New CountedLayerInterfaceFactoryPart.jinit_CountedLayerInterfaceFactoryPart(0, layerInterfaceFactoryInterface))
                index :+ 1
            Wend
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Total Parts: ")
        stringBuffer.appendint(Self.list_MakeCountedPartsSingletonArrayFactory_t.size())
        stringBuffer.append(" Counted: ")
        stringBuffer.appendint(countedBasicArrayList.size())
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE)
        Local newPartInterfaceArray:PartInterface[] = New PartInterface[Self.list_MakeCountedPartsSingletonArrayFactory_t.size()]
        Local newSize:Int = newPartInterfaceArray.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < newSize
            newPartInterfaceArray[index] = PartInterface(Self.list_MakeCountedPartsSingletonArrayFactory_t.get(index))
                index :+ 1
            Wend
        End If
        Return newPartInterfaceArray
    End Method
End Type

Type MakeCountedPartsSingletonArrayFactory_S
    Global jinst:MakeCountedPartsSingletonArrayFactory_S
    Field instance:MakeCountedPartsSingletonArrayFactory

    Function jc:MakeCountedPartsSingletonArrayFactory_S()
        If jinst = Null Then
            jinst = New MakeCountedPartsSingletonArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MakeCountedPartsSingletonArrayFactory.jinit_MakeCountedPartsSingletonArrayFactory()
    End Method
    

    Function getInstance:MakeCountedPartsSingletonArrayFactory()
        Return MakeCountedPartsSingletonArrayFactory_S.jc().instance
    End Function
End Type

Function jcast_MakeCountedPartsSingletonArrayFactory_countedpickeduplayerinterfacefactory:CountedPickedUpLayerInterfaceFactory(o:Object)
    Return CountedPickedUpLayerInterfaceFactory(o)
End Function

