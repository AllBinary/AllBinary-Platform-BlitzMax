' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses NullUtil GamePersistanceStrings LogUtil CommonStrings EnumerationUtil InputToGameKeyMapping NullInputMappingEventListener InputMappingEventListenerInterface InputPersistance AbeClientInformationInterface Exception InputMappingEvent PreLogUtil BasicArrayList ABHashtable Enumeration Input StringMaker

Type PersistentInputMapping Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field enumerationUtil_PersistentInputMapping_t:EnumerationUtil
    Field inputMapping_PersistentInputMapping:InputToGameKeyMapping
    Field inputMappingEventListenerInterface_PersistentInputMapping_t:InputMappingEventListenerInterface
    Field inputPersistance_PersistentInputMapping_t:InputPersistance
    Field inputMappingEvent_PersistentInputMapping_t:InputMappingEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PersistentInputMapping()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.enumerationUtil_PersistentInputMapping_t = EnumerationUtil_S.getInstance()
        Self.inputMapping_PersistentInputMapping = New InputToGameKeyMapping.jinit_InputToGameKeyMapping()
        Self.inputMappingEventListenerInterface_PersistentInputMapping_t = NullInputMappingEventListener_S.jc().NULL_INPUT_MAPPING_EVENT_LISTENER
        Self.inputMappingEvent_PersistentInputMapping_t = New InputMappingEvent.jinit_InputMappingEvent(Self)
    End Method
    

    Method jinit_PersistentInputMapping:PersistentInputMapping(name:String)
        Self.jfields_PersistentInputMapping()
        Self.inputPersistance_PersistentInputMapping_t = New InputPersistance.jinit_InputPersistance(name)
        Return Self
    End Method
    

    Method getTotalMapped:Int()
        Return Self.getInputMapping().getHashtable().size()
    End Method
    

    Method isDefaultNew:Int()
        Return False
    End Method
    

    Method getDefault:InputToGameKeyMapping()
        Return InputToGameKeyMapping_S.getNullInstance()
    End Method
    

    Method setDefault(abeClientInformation:AbeClientInformationInterface)
        Self.getInputMapping().removeAll()
        Self.getInputMapping().addMapping(Self.getDefault())
        Self.save(abeClientInformation)
    End Method
    

    Method update(abeClientInformation:AbeClientInformationInterface)
        Self.inputPersistance_PersistentInputMapping_t.deleteAll(abeClientInformation)
        Self.save(abeClientInformation)
    End Method
    

    Method save(abeClientInformation:AbeClientInformationInterface)
        Self.inputPersistance_PersistentInputMapping_t.save(abeClientInformation, Self.getInputMapping().getHashtable())
        Self.inputMappingEvent_PersistentInputMapping_t.setInputToGameKeyMapping(Self.getInputMapping())
        If Self.getInputMappingEventListenerInterface() <> Null Then
            Self.getInputMappingEventListenerInterface().onInputMappingEvent(Self.inputMappingEvent_PersistentInputMapping_t)
        End If
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.INIT)
        Try
            Self.inputPersistance_PersistentInputMapping_t.loadAll(abeClientInformation)
        Catch e:Exception
            PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.INIT, e)
            Self.inputPersistance_PersistentInputMapping_t.deleteRecoreStore(abeClientInformation)
            Self.setDefault(abeClientInformation)
            Self.inputPersistance_PersistentInputMapping_t.loadAll(abeClientInformation)
        End Try
        Local list:BasicArrayList = Self.inputPersistance_PersistentInputMapping_t.getList()
        Local totalMappedTo:Int = 0
        Local size:Int = list.size()
        Local hashtable:ABHashtable
        Local enumeration_l:Enumeration
        Local mappedToInput:Input
        Local gameActionInput:Input
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            hashtable = ABHashtable(list.objectArray[index])
            enumeration_l = hashtable.keys()
            #jl2
            While Self.enumerationUtil_PersistentInputMapping_t.hasMoreElements(enumeration_l)
                mappedToInput = Input(Self.enumerationUtil_PersistentInputMapping_t.nextElement(enumeration_l))
                gameActionInput = Input(hashtable.get(mappedToInput))
                totalMappedTo :+ 1
                Self.getInputMapping().add(gameActionInput, mappedToInput)
            Wend
                index :+ 1
            Wend
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("End - Total Loaded Keys Mapped: ")
        stringBuffer.appendint(Self.getTotalMapped())
        stringBuffer.append(" to: ")
        stringBuffer.appendint(totalMappedTo)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.INIT)
    End Method
    

    Method setInputMappingEventListenerInterface(inputMappingEventListenerInterface_l:InputMappingEventListenerInterface)
        Self.inputMappingEventListenerInterface_PersistentInputMapping_t = inputMappingEventListenerInterface_l
    End Method
    

    Method getInputMappingEventListenerInterface:InputMappingEventListenerInterface()
        Return Self.inputMappingEventListenerInterface_PersistentInputMapping_t
    End Method
    

    Method getInputMapping:InputToGameKeyMapping()
        Return Self.inputMapping_PersistentInputMapping
    End Method
    

    Method isDelete:Int(input_l:Input)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method isSystemInput:Int(input_l:Input)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
End Type

Type PersistentInputMapping_S
    Global jinst:PersistentInputMapping_S
    Field instance:Object

    Function jc:PersistentInputMapping_S()
        If jinst = Null Then
            jinst = New PersistentInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:PersistentInputMapping()
        If PersistentInputMapping_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            PersistentInputMapping_S.jc().instance = New PersistentInputMapping.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        End If
        Return PersistentInputMapping(PersistentInputMapping_S.jc().instance)
    End Function
End Type

