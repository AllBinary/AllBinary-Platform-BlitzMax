' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses Reader IOException

Type NullReader Extends Reader

    Method jinit_NullReader:NullReader()
        Self.jinit_Reader()
        Return Self
    End Method
    

    Method read:Int()
        Return -1
    End Method
    

    Method read:Int(cbuf:Int[], off:Int, len_:Int)
        Return -1
    End Method
    

    Method ready:Int()
        Return False
    End Method
    

    Method skip:Long(n:Long)
        Return 0:Long
    End Method
    

    Method close()
    End Method
End Type

Type NullReader_S
    Global jinst:NullReader_S
    Field NULL_READER:NullReader

    Function jc:NullReader_S()
        If jinst = Null Then
            jinst = New NullReader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_READER = New NullReader.jinit_NullReader()
    End Method
End Type

