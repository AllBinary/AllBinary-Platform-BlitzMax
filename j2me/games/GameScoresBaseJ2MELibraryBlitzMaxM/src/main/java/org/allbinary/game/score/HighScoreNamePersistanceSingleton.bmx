' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses LogUtil TsUtil CommonStrings PlatformRecordIdUtil StringUtil BasicArrayListD BasicArrayList JInteger AbeClientInformationInterface GameInfo Exception NullRecordStore RecordStore PreLogUtil StringMaker RecordStoreException NullRecordFilter NullRecordComparator RecordEnumeration SmallIntegerSingletonFactory ByteArrayInputStream DataInputStream ExceptionUtil ByteArrayOutputStream DataOutputStream

Type HighScoreNamePersistanceSingleton Extends JObject
    Field logUtil_t:LogUtil
    Field tsUtil_HighScoreNamePersistanceSingleton_t:TsUtil
    Field commonStrings_HighScoreNamePersistanceSingleton_t:CommonStrings
    Field platformRecordIdUtil_HighScoreNamePersistanceSingleton_t:PlatformRecordIdUtil
    Field RECORD_ID_HighScoreNamePersistanceSingleton:String
    Field name_HighScoreNamePersistanceSingleton:String
    Field nameBasicArrayList_HighScoreNamePersistanceSingleton:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoreNamePersistanceSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tsUtil_HighScoreNamePersistanceSingleton_t = TsUtil_S.getInstance()
        Self.commonStrings_HighScoreNamePersistanceSingleton_t = CommonStrings_S.getInstance()
        Self.platformRecordIdUtil_HighScoreNamePersistanceSingleton_t = PlatformRecordIdUtil_S.getInstance()
        Self.RECORD_ID_HighScoreNamePersistanceSingleton = "_SN"
        Self.name_HighScoreNamePersistanceSingleton = StringUtil_S.getInstance().EMPTY_STRING
        Self.nameBasicArrayList_HighScoreNamePersistanceSingleton = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_HighScoreNamePersistanceSingleton:HighScoreNamePersistanceSingleton()
        Self.jfields_HighScoreNamePersistanceSingleton()
        Return Self
    End Method
    

    Method clear()
        Self.name_HighScoreNamePersistanceSingleton = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method deleteAll(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo)
        Local size:Int = Self.nameBasicArrayList_HighScoreNamePersistanceSingleton.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local integer_l:JInteger = JInteger(Self.nameBasicArrayList_HighScoreNamePersistanceSingleton.objectArray[index])
            Self.delete_(abeClientInformation, gameInfo_l, integer_l.intValue())
                index :+ 1
            Wend
        End If
        Self.clear()
    End Method
    

    Method getRecordId:String(abeClientInformation:AbeClientInformationInterface)
        Return Self.platformRecordIdUtil_HighScoreNamePersistanceSingleton_t.getRecordId(abeClientInformation, Self.RECORD_ID_HighScoreNamePersistanceSingleton)
    End Method
    

    Method delete_(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, deleteId:Int)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Deleting: ").appendint(deleteId).toString(), Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.delete__u0)
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            recordStore_l.deleteRecord(deleteId)
        Catch e:Exception
            Throw e
        Finally
            If recordStore_l <> Null Then
                PreLogUtil_S.put("Closing RecordStore", Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.delete__u0)
                recordStore_l.closeRecordStore()
            End If
        End Try
    End Method
    

    Method getIds:BasicArrayList()
        Return Self.nameBasicArrayList_HighScoreNamePersistanceSingleton
    End Method
    

    Method load:String(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            If Self.name_HighScoreNamePersistanceSingleton = StringUtil_S.getInstance().EMPTY_STRING Then
                Local LOADING_ID:String = "Loading id: "
                recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
                Local recordEnum:RecordEnumeration = recordStore_l.enumerateRecords(NullRecordFilter_S.jc().NULL_RECORD_FILTER, NullRecordComparator_S.jc().NULL_RECORD_COMPARATOR, True)
                Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
                Local recordAsBytes:Int[]
                Local byteArrayInputStream_l:ByteArrayInputStream
                Local inputStream:DataInputStream
                #jl2
                While recordEnum.hasNextElement()
                    Local id:Int = recordEnum.nextRecordId()
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(LOADING_ID).appendint(id).toString(), Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.LOAD)
                    recordAsBytes = Self.tsUtil_HighScoreNamePersistanceSingleton_t.getRecord(recordStore_l, id)
                    byteArrayInputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(recordAsBytes)
                    inputStream = New DataInputStream.jinit_DataInputStream(byteArrayInputStream_l)
                    #jl3
                    While inputStream.available() > 0
                        Self.name_HighScoreNamePersistanceSingleton = inputStream.readUTF()
                    Wend
                    Self.nameBasicArrayList_HighScoreNamePersistanceSingleton.add(smallIntegerSingletonFactory_l.getAt(id))
                Wend
            End If
        Catch e:Exception
            Self.save(abeClientInformation, gameInfo_l, Self.name_HighScoreNamePersistanceSingleton)
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_HighScoreNamePersistanceSingleton_t.EXCEPTION_LABEL).append(ExceptionUtil_S.getInstance().getStackTrace(e)).toString(), Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.LOAD)
        Finally
            Try
                If recordStore_l <> Null Then
                    PreLogUtil_S.put("Closing RecordStore", Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.LOAD)
                    recordStore_l.closeRecordStore()
                End If
            Catch e:RecordStoreException
                Self.logUtil_t.put(Self.commonStrings_HighScoreNamePersistanceSingleton_t.EXCEPTION_t, Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.LOAD, e)
            End Try
        End Try
        Return Self.name_HighScoreNamePersistanceSingleton
    End Method
    

    Method save(abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo, name:String)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Saving: ").append(name).toString(), Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.SAVE)
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local outputStream:DataOutputStream = New DataOutputStream.jinit_DataOutputStream(byteArrayOutputStream_l)
            outputStream.writeUTF(name)
            Local savedGameBytes:Int[] = byteArrayOutputStream_l.toByteArray()
            recordStore_l.addRecord(savedGameBytes, 0, savedGameBytes.Length)
            Self.name_HighScoreNamePersistanceSingleton = name
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_HighScoreNamePersistanceSingleton_t.EXCEPTION_t, Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.SAVE, e)
        Finally
            Try
                If recordStore_l <> Null Then
                    PreLogUtil_S.put("Closing RecordStore", Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.SAVE)
                    recordStore_l.closeRecordStore()
                End If
            Catch e:RecordStoreException
                Self.logUtil_t.put(Self.commonStrings_HighScoreNamePersistanceSingleton_t.EXCEPTION_t, Self, Self.commonStrings_HighScoreNamePersistanceSingleton_t.SAVE, e)
            End Try
        End Try
    End Method
End Type

Type HighScoreNamePersistanceSingleton_S
    Global jinst:HighScoreNamePersistanceSingleton_S
    Field SINGLETON:HighScoreNamePersistanceSingleton

    Function jc:HighScoreNamePersistanceSingleton_S()
        If jinst = Null Then
            jinst = New HighScoreNamePersistanceSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New HighScoreNamePersistanceSingleton.jinit_HighScoreNamePersistanceSingleton()
    End Method
    

    Function getInstance:HighScoreNamePersistanceSingleton()
        Return HighScoreNamePersistanceSingleton_S.jc().SINGLETON
    End Function
End Type

