' Generated Code Do Not Modify
' package org.allbinary.game.gd.resource
' juses

Type GDLazyResources Extends JObject
    Field imageResourceWidthArray:Int[]
    Field imageResourceHeightArray:Int[]
    Field requiredResourcesBeforeLoadingArray:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GDLazyResources()
        Self.imageResourceWidthArray = New Int[0]
        Self.imageResourceHeightArray = New Int[0]
        Self.requiredResourcesBeforeLoadingArray = New String[0]
    End Method

    Method jinit_GDLazyResources:GDLazyResources()
        Self.jfields_GDLazyResources()
        Return Self
    End Method
End Type

Type GDLazyResources_S
    Global jinst:GDLazyResources_S
    Field instance:GDLazyResources

    Function jc:GDLazyResources_S()
        If jinst = Null Then
            jinst = New GDLazyResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GDLazyResources.jinit_GDLazyResources()
    End Method
    

    Function getInstance:GDLazyResources()
        Return GDLazyResources_S.jc().instance
    End Function
End Type

