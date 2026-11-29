' Generated Code Do Not Modify
' package org.allbinary.graphics.threed
' juses

Type GLHolder Extends JObject
    Field isCreated:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GLHolder()
        Self.isCreated = True
    End Method
    

    Method jinit_GLHolder:GLHolder()
        Self.jfields_GLHolder()
        Return Self
    End Method
    

    Method runOnSurfaceCreated(renderer:Object)
    End Method
    

    Method runOnSurfaceChanged(renderer:Object, width:Int, height:Int)
    End Method
    

    Method run(renderer:Object)
    End Method
End Type

Type GLHolder_S
    Global jinst:GLHolder_S

    Function jc:GLHolder_S()
        If jinst = Null Then
            jinst = New GLHolder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

