' Generated Code Do Not Modify
' package org.allbinary.game.gd.resource
' juses

Type GDResources Extends JObject
    Field resourceStringArray:String[]
    Field currentLayoutRequiredTotal:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GDResources()
        Self.resourceStringArray = New String[0]
    End Method

    Method jinit_GDResources:GDResources()
        Self.jfields_GDResources()
        Return Self
    End Method
End Type

Type GDResources_S
    Global jinst:GDResources_S
    Field instance:GDResources

    Function jc:GDResources_S()
        If jinst = Null Then
            jinst = New GDResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GDResources.jinit_GDResources()
    End Method
    

    Function getInstance:GDResources()
        Return GDResources_S.jc().instance
    End Function
End Type

