' Generated Code Do Not Modify
' package org.allbinary.media.image.io
' juses JLong Exception

Interface ImageIOInterface
    Method save(frame:JLong)
End Interface

Type ImageIOInterface_S
    Global jinst:ImageIOInterface_S

    Function jc:ImageIOInterface_S()
        If jinst = Null Then
            jinst = New ImageIOInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

