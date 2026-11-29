' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses AllBinaryEventObject ResourceLoadingLevelFactory ResourceLoadingLevel

Type GameInitializedEvent Extends AllBinaryEventObject
    Field resourceLoadingLevel_GameInitializedEvent_t:ResourceLoadingLevel
    Field level_GameInitializedEvent:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInitializedEvent()
        Self.resourceLoadingLevel_GameInitializedEvent_t = ResourceLoadingLevelFactory_S.getInstance().LEVEL
    End Method
    

    Method jinit_GameInitializedEvent:GameInitializedEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.jfields_GameInitializedEvent()
        Return Self
    End Method
    

    Method setLevel(level:Int)
        Self.level_GameInitializedEvent = level
        Self.resourceLoadingLevel_GameInitializedEvent_t = ResourceLoadingLevelFactory_S.getInstance().LEVEL
    End Method
    

    Method getLevel:Int()
        Return Self.level_GameInitializedEvent
    End Method
    

    Method setResourceLoadingLevel(resourceLoadingLevel_l:ResourceLoadingLevel)
        Self.resourceLoadingLevel_GameInitializedEvent_t = resourceLoadingLevel_l
        Self.level_GameInitializedEvent = Self.resourceLoadingLevel_GameInitializedEvent_t.getLevel()
    End Method
    

    Method getResourceLoadingLevel:ResourceLoadingLevel()
        Return Self.resourceLoadingLevel_GameInitializedEvent_t
    End Method
End Type

Type GameInitializedEvent_S
    Global jinst:GameInitializedEvent_S

    Function jc:GameInitializedEvent_S()
        If jinst = Null Then
            jinst = New GameInitializedEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

