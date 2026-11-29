' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses LogUtil CommonStrings PersistanceStrings PlatformRecordIdUtil BasicArrayListD BasicArrayList RecordStore AbeClientInformationInterface Exception JInteger NullRecordStore PreLogUtil StringMaker

Type BasicPersitance Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field persistanceStrings_t:PersistanceStrings
    Field platformRecordIdUtil_BasicPersitance_t:PlatformRecordIdUtil
    Field recordId_BasicPersitance:String
    Field valueList:BasicArrayList
    Field idList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicPersitance()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.persistanceStrings_t = PersistanceStrings_S.getInstance()
        Self.platformRecordIdUtil_BasicPersitance_t = PlatformRecordIdUtil_S.getInstance()
        Self.valueList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.idList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicPersitance:BasicPersitance(recordId:String)
        Self.jfields_BasicPersitance()
        Self.recordId_BasicPersitance = recordId
        Return Self
    End Method
    

    Method deleteRecoreStore(abeClientInformation:AbeClientInformationInterface)
        RecordStore_S.deleteRecordStore(Self.getRecordId(abeClientInformation))
    End Method
    

    Method deleteAll(abeClientInformation:AbeClientInformationInterface)
        Local size:Int = Self.idList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local integer_l:JInteger = JInteger(Self.idList.objectArray[index])
            Self.delete_(abeClientInformation, integer_l.intValue())
                index :+ 1
            Wend
        End If
        Self.clear()
    End Method
    

    Method delete_(abeClientInformation:AbeClientInformationInterface, deleteId:Int)
        Local recordStore_l:RecordStore = NullRecordStore_S.jc().NULL_RECORD_STORE
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.persistanceStrings_t.DELETING_WITH_ID).appendint(deleteId).toString(), Self, Self.commonStrings_t.delete__u0)
            recordStore_l = RecordStore_S.openRecordStore(Self.getRecordId(abeClientInformation), True)
            recordStore_l.deleteRecord(deleteId)
        Catch e:Exception
            Throw e
        Finally
            If recordStore_l <> Null Then
                PreLogUtil_S.put(Self.persistanceStrings_t.CLOSING_RECORDSTORE, Self, Self.commonStrings_t.delete__u0)
                recordStore_l.closeRecordStore()
            End If
        End Try
    End Method
    

    Method getRecordId:String(abeClientInformation:AbeClientInformationInterface)
        Return Self.platformRecordIdUtil_BasicPersitance_t.getRecordId(abeClientInformation, Self.recordId_BasicPersitance)
    End Method
    

    Method getList:BasicArrayList()
        Return Self.valueList
    End Method
    

    Method getIds:BasicArrayList()
        Return Self.idList
    End Method
    

    Method clear()
        Self.valueList.clear()
        Self.idList.clear()
    End Method
End Type

Type BasicPersitance_S
    Global jinst:BasicPersitance_S

    Function jc:BasicPersitance_S()
        If jinst = Null Then
            jinst = New BasicPersitance_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

