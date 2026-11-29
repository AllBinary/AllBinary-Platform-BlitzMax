' Generated Code Do Not Modify
' package org.allbinary.media.image.filter
' juses FileFilter File

Type ImageFileFilter Extends FileFilter

    Method jinit_ImageFileFilter:ImageFileFilter()
        Self.jinit_FileFilter()
        Return Self
    End Method
    

    Method accept:Int(f:File)
        If f.isDirectory() Then
            Return True
        End If
        Local s:String = f.getName()
        Local i:Int = JR.lastIndexOf(s, Chr(Asc(".")))
        If (i > 0) And (i < ((s).Length - 1)) Then
            Local ext:String = ((s)[i + 1..]).ToLower()
            If (ext = "jpg") Or (ext = "jpeg") Then
                Return True
            End If
        End If
        Return False
    End Method
    

    Method getDescription:String()
        Return "Accepts .jpg and .jpeg files"
    End Method
End Type

Type ImageFileFilter_S
    Global jinst:ImageFileFilter_S

    Function jc:ImageFileFilter_S()
        If jinst = Null Then
            jinst = New ImageFileFilter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

