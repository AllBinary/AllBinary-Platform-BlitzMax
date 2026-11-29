' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses RecordComparator

Type NullRecordComparator Extends JObject Implements RecordComparator

    Method jinit_NullRecordComparator:NullRecordComparator()
        Return Self
    End Method
    

    Method compare:Int(rec1:Int[], rec2:Int[])
        Return 0
    End Method
End Type

Type NullRecordComparator_S
    Global jinst:NullRecordComparator_S
    Field NULL_RECORD_COMPARATOR:NullRecordComparator

    Function jc:NullRecordComparator_S()
        If jinst = Null Then
            jinst = New NullRecordComparator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RECORD_COMPARATOR = New NullRecordComparator.jinit_NullRecordComparator()
    End Method
End Type

