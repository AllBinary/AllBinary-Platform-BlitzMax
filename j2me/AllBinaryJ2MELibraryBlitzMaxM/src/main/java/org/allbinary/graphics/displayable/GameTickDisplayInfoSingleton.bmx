' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses DisplayInfoSingleton

Type GameTickDisplayInfoSingleton Extends JObject
    Field displayInfoSingleton_GameTickDisplayInfoSingleton_t:DisplayInfoSingleton
    Field lastWidth_GameTickDisplayInfoSingleton:Int
    Field lastHeight_GameTickDisplayInfoSingleton:Int
    Field lastHalfWidth_GameTickDisplayInfoSingleton:Int
    Field lastHalfHeight_GameTickDisplayInfoSingleton:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameTickDisplayInfoSingleton()
        Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t = DisplayInfoSingleton_S.getInstance()
        Self.lastWidth_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastWidth()
        Self.lastHeight_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHeight()
        Self.lastHalfWidth_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHalfWidth()
        Self.lastHalfHeight_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHalfHeight()
    End Method

    Method jinit_GameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton()
        Self.jfields_GameTickDisplayInfoSingleton()
        Return Self
    End Method
    

    Method update()
        Self.lastWidth_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastWidth()
        Self.lastHeight_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHeight()
        Self.lastHalfWidth_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHalfWidth()
        Self.lastHalfHeight_GameTickDisplayInfoSingleton = Self.displayInfoSingleton_GameTickDisplayInfoSingleton_t.getLastHalfHeight()
    End Method
    

    Method getLastWidth:Int()
        Return Self.lastWidth_GameTickDisplayInfoSingleton
    End Method
    

    Method getLastHeight:Int()
        Return Self.lastHeight_GameTickDisplayInfoSingleton
    End Method
    

    Method getLastHalfWidth:Int()
        Return Self.lastHalfWidth_GameTickDisplayInfoSingleton
    End Method
    

    Method getLastHalfHeight:Int()
        Return Self.lastHalfHeight_GameTickDisplayInfoSingleton
    End Method
End Type

Type GameTickDisplayInfoSingleton_S
    Global jinst:GameTickDisplayInfoSingleton_S
    Field instance:GameTickDisplayInfoSingleton

    Function jc:GameTickDisplayInfoSingleton_S()
        If jinst = Null Then
            jinst = New GameTickDisplayInfoSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameTickDisplayInfoSingleton.jinit_GameTickDisplayInfoSingleton()
    End Method
    

    Function getInstance:GameTickDisplayInfoSingleton()
        Return GameTickDisplayInfoSingleton_S.jc().instance
    End Function
End Type

