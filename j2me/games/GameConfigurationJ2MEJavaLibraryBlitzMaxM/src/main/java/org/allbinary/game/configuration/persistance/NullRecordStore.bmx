' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses RecordStore

Type NullRecordStore Extends RecordStore

    Method jinit_NullRecordStore:NullRecordStore()
        Self.jinit_RecordStore()
        Return Self
    End Method
End Type

Type NullRecordStore_S
    Global jinst:NullRecordStore_S
    Field NULL_RECORD_STORE:NullRecordStore

    Function jc:NullRecordStore_S()
        If jinst = Null Then
            jinst = New NullRecordStore_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RECORD_STORE = New NullRecordStore.jinit_NullRecordStore()
    End Method
End Type

