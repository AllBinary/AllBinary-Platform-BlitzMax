' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses BasicPersitance TsUtil HashtableUtil NullRecordStore RecordStore PreLogUtil NullRecordFilter NullRecordComparator RecordEnumeration Input ABHashtable GameKeyMappingFactory StringMaker InputFactory SmallIntegerSingletonFactory StdUtil ByteArrayInputStream DataInputStream JInteger Exception AbeClientInformationInterface StringUtil ByteArrayOutputStream DataOutputStream BasicArrayList CommonSeps

Type InputPersistance Extends BasicPersitance
    Field tsUtil_InputPersistance_t:TsUtil
    Field hashtableUtil_InputPersistance_t:HashtableUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputPersistance()
        Self.tsUtil_InputPersistance_t = TsUtil_S.getInstance()
        Self.hashtableUtil_InputPersistance_t = HashtableUtil_S.getInstance()
    End Method
    

    Method jinit_InputPersistance:InputPersistance(name:String)
        Self.jinit_BasicPersitance(name)
        Self.jfields_InputPersistance()
        Return Self
    End Method
    

    Method loadAll(abeClientInformation:AbeClientInformationInterface)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
            Local gameActionInputId:Long = 0:Long
            Local inputId:Long = 0:Long
            Local gameActionInput:Input
            Local input_l:Input
            Local hashtable:ABHashtable
            Local gameKeyFactory:GameKeyMappingFactory = GameKeyMappingFactory_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
            Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
            Local stdUtil_l:StdUtil = StdUtil_S.getInstance()
            Local recordAsBytes:Int[]
            Local byteArrayInputStream_l:ByteArrayInputStream
            Local inputStream:DataInputStream
            #jl1
            While recordEnum.hasNextElement()
                Local id:Int = recordEnum.nextRecordId()
                stringBuffer.delete_(0, stringBuffer.length())
                Self.logUtil_t.putF(stringBuffer.append(Self.persistanceStrings_t.LOADING_ID).appendint(id).toString(), Self, Self.persistanceStrings_t.LOAD_ALL)
                recordAsBytes = Self.tsUtil_InputPersistance_t.getRecord(recordStore_l, id)
                If recordAsBytes <> Null Then
                    byteArrayInputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordAsBytes)
                    inputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStream_l)
                    hashtable = stdUtil_l.createHashtable()
                    Local value:Int = 0
                    #jl2
                    While inputStream.available() > 0
                        Local gameActionInputIdAsString:String = inputStream.readUTF()
                        value = JInteger_S.parseInt(gameActionInputIdAsString)
                        gameActionInputId = Long(value)
                        inputStream.readUTF()
                        value = JInteger_S.parseInt(inputStream.readUTF())
                        inputId = Long(value)
                        gameActionInput = gameKeyFactory.getGameKey(Int(gameActionInputId))
                        input_l = inputFactory_l.getInstanceById(Int(inputId))
                        If (input_l = inputFactory_l.NO_INPUT) Or (gameActionInput = Null) Then
                            stringBuffer.delete_(0, stringBuffer.length())
                            If input_l = inputFactory_l.NO_INPUT Then
                                stringBuffer.append(Self.persistanceStrings_t.ERROR_LOADING_ID)
                                stringBuffer.appendlong(inputId)
                                stringBuffer.append(Self.persistanceStrings_t.GAME_ACTION_INPUT)
                                stringBuffer.appendlong(gameActionInputId)
                                PreLogUtil_S.put(stringBuffer.toString(), Self, Self.persistanceStrings_t.LOAD_ALL)
                            End If
                            If gameActionInput = Null Then
                                stringBuffer.delete_(0, stringBuffer.length())
                                stringBuffer.append(Self.persistanceStrings_t.ERROR_LOADING)
                                stringBuffer.appendlong(gameActionInputId)
                                stringBuffer.append(Self.persistanceStrings_t.ID)
                                stringBuffer.appendlong(inputId)
                                PreLogUtil_S.put(stringBuffer.toString(), Self, Self.persistanceStrings_t.LOAD_ALL)
                            End If
                        Else
                        End If
                        hashtable.put(input_l, gameActionInput)
                    Wend
                    Self.valueList.add(hashtable)
                    Self.idList.add(smallIntegerSingletonFactory_l.getAt(id))
                Else
                End If
            Wend
        Catch e:Exception
            Throw e
        Finally
            If recordStore_l <> Null Then
                PreLogUtil_S.put(Self.persistanceStrings_t.CLOSING_RECORDSTORE, Self, Self.persistanceStrings_t.LOAD_ALL)
                recordStore_l.closeRecordStore()
            End If
        End Try
    End Method
    

    Method save(abeClientInformation:AbeClientInformationInterface, hashtable:ABHashtable)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            PreLogUtil_S.put(stringBuffer.append(Self.persistanceStrings_t.SAVING).append(StringUtil_S.getInstance().toString(hashtable)).toString(), Self, Self.commonStrings_t.SAVE)
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local outputStream:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(byteArrayOutputStream_l)
            Local gameActionInput:Input
            Local list:BasicArrayList
            Local input_l:Input
            Local savedGameBytes:Int[]
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
            Local inputObjectArray:Object[] = Self.hashtableUtil_InputPersistance_t.getKeysAsArray(hashtable)
            Local size:Int = inputObjectArray.Length
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                gameActionInput = Input(inputObjectArray[index])
                list = BasicArrayList(hashtable.get(inputObjectArray[index]))
                If 1 Then
                    Local index2:Int = 0
                    #jl4
                    While index2 < list.size()
                    Local gameActionInputIdAsString:String = smallIntegerSingletonFactory_l.getAt(gameActionInput.getId()).toString()
                    outputStream.writeUTF(gameActionInputIdAsString)
                    outputStream.writeUTF(commonSeps_l.EQUALS)
                    input_l = Input(list.objectArray[index2])
                    Local inputIdAsString:String = smallIntegerSingletonFactory_l.getAt(input_l.getId()).toString()
                    outputStream.writeUTF(inputIdAsString)
                        index2 :+ 1
                    Wend
                End If
                    index :+ 1
                Wend
            End If
            savedGameBytes = byteArrayOutputStream_l.toByteArray()
            recordStore_l.addRecord(savedGameBytes, 0, savedGameBytes.Length)
        Catch e:Exception
            Throw e
        Finally
            If recordStore_l <> Null Then
                PreLogUtil_S.put(Self.persistanceStrings_t.CLOSING_RECORDSTORE, Self, Self.commonStrings_t.SAVE)
                recordStore_l.closeRecordStore()
            End If
        End Try
    End Method
End Type

Type InputPersistance_S
    Global jinst:InputPersistance_S

    Function jc:InputPersistance_S()
        If jinst = Null Then
            jinst = New InputPersistance_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

