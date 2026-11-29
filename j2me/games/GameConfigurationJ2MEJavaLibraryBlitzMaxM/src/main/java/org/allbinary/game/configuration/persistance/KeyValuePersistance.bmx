' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses BasicPersitance TsUtil AbeClientInformationInterface Exception NullRecordStore RecordStore PreLogUtil NullRecordFilter NullRecordComparator RecordEnumeration ABHashtable SmallIntegerSingletonFactory StringMaker ByteArrayInputStream DataInputStream StringUtil ByteArrayOutputStream DataOutputStream CommonSeps HashtableUtil

Type KeyValuePersistance Extends BasicPersitance
    Field tsUtil_KeyValuePersistance_t:TsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyValuePersistance()
        Self.tsUtil_KeyValuePersistance_t = TsUtil_S.getInstance()
    End Method
    

    Method jinit_KeyValuePersistance:KeyValuePersistance(recordId:String)
        Self.jinit_BasicPersitance(recordId)
        Self.jfields_KeyValuePersistance()
        Return Self
    End Method
    

    Method loadAll(abeClientInformation:AbeClientInformationInterface)
        Self.loadAllSize(abeClientInformation, 1)
    End Method
    

    Method loadAllSize(abeClientInformation:AbeClientInformationInterface, size:Int)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
            Local hashtable:ABHashtable
            Local name:String = ""
            Local value:String = ""
            Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local recordAsBytes:Int[]
            Local byteArrayInputStream_l:ByteArrayInputStream
            Local inputStream:DataInputStream
            #jl1
            While recordEnum.hasNextElement()
                Local id:Int = recordEnum.nextRecordId()
                stringBuffer.delete_(0, stringBuffer.length())
                Self.logUtil_t.putF(stringBuffer.append(Self.persistanceStrings_t.LOADING_ID).appendint(id).toString(), Self, Self.persistanceStrings_t.LOAD_ALL)
                recordAsBytes = Self.tsUtil_KeyValuePersistance_t.getRecord(recordStore_l, id)
                If recordAsBytes <> Null Then
                    byteArrayInputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordAsBytes)
                    inputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStream_l)
                    hashtable = New ABHashtable.jinit_ABHashtable()
                    If 1 Then
                        Local index:Int = 0
                        #jl2
                        While index < size
                        name = inputStream.readUTF()
                        inputStream.readUTF()
                        value = inputStream.readUTF()
                        hashtable.put(name, value)
                            index :+ 1
                        Wend
                    End If
                    Self.valueList.add(hashtable)
                    Self.idList.add(smallIntegerSingletonFactory_l.getAt(id))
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
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.persistanceStrings_t.SAVING).append(StringUtil_S.getInstance().toString(hashtable)).toString(), Self, Self.commonStrings_t.SAVE)
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local outputStream:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(byteArrayOutputStream_l)
            Local value:String = ""
            Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
            Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
            Local anyType:Object
            Local size:Int = objectArray.Length
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                outputStream.writeUTF(String(objectArray[index]))
                outputStream.writeUTF(commonSeps_l.EQUALS)
                anyType = objectArray[index]
                value = String(hashtable.get(anyType))
                outputStream.writeUTF(value)
                    index :+ 1
                Wend
            End If
            Local tsUtil_l:TsUtil = TsUtil_S.getInstance()
            Local savedGameBytes:Int[] = tsUtil_l.getByteArray(byteArrayOutputStream_l.toString())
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
    

    Method get:ABHashtable(index:Int)
        Local hashtable:ABHashtable = ABHashtable(Self.valueList.objectArray[index])
        Return hashtable
    End Method
End Type

Type KeyValuePersistance_S
    Global jinst:KeyValuePersistance_S

    Function jc:KeyValuePersistance_S()
        If jinst = Null Then
            jinst = New KeyValuePersistance_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

