' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses RecordFilter

Type NullRecordFilter Extends JObject Implements RecordFilter

    Method jinit_NullRecordFilter:NullRecordFilter()
        Return Self
    End Method
    

    Method matches:Int(candidate:Int[])
        Return True
    End Method
End Type

Type NullRecordFilter_S
    Global jinst:NullRecordFilter_S
    Field NULL_RECORD_FILTER:NullRecordFilter

    Function jc:NullRecordFilter_S()
        If jinst = Null Then
            jinst = New NullRecordFilter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RECORD_FILTER = New NullRecordFilter.jinit_NullRecordFilter()
    End Method
End Type

