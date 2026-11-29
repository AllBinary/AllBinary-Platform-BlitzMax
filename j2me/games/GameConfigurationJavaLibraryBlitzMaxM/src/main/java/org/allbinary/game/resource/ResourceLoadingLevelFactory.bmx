' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses ResourceLoadingLevel JInteger

Type ResourceLoadingLevelFactory Extends JObject
    Field LOAD_EARLY:ResourceLoadingLevel
    Field LOAD_TOUCH:ResourceLoadingLevel
    Field LOAD_GAME:ResourceLoadingLevel
    Field LEVEL:ResourceLoadingLevel
    Field MAX_LEVEL:ResourceLoadingLevel
    Field LOAD_ALL:ResourceLoadingLevel
    Field RESOURCE_LOADING_LEVEL_ARRAY_ResourceLoadingLevelFactory:ResourceLoadingLevel[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResourceLoadingLevelFactory()
        Self.LOAD_EARLY = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Load Early", JInteger_S.jc().MAX_VALUE)
        Self.LOAD_TOUCH = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Load Touch", JInteger_S.jc().MAX_VALUE - 1)
        Self.LOAD_GAME = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Load Game", JInteger_S.jc().MAX_VALUE - 2)
        Self.LEVEL = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Level", JInteger_S.jc().MAX_VALUE - 99)
        Self.MAX_LEVEL = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Max Level", JInteger_S.jc().MAX_VALUE - 100)
        Self.LOAD_ALL = New ResourceLoadingLevel.jinit_ResourceLoadingLevel("Load All", -1)
        Self.RESOURCE_LOADING_LEVEL_ARRAY_ResourceLoadingLevelFactory = [ResourceLoadingLevel(Self.LOAD_ALL), ResourceLoadingLevel(Self.MAX_LEVEL), ResourceLoadingLevel(Self.LEVEL), ResourceLoadingLevel(Self.LOAD_GAME), ResourceLoadingLevel(Self.LOAD_TOUCH), ResourceLoadingLevel(Self.LOAD_EARLY)]
    End Method

    Method jinit_ResourceLoadingLevelFactory:ResourceLoadingLevelFactory()
        Self.jfields_ResourceLoadingLevelFactory()
        Return Self
    End Method
    

    Method getLevelString:String(level:Int)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.RESOURCE_LOADING_LEVEL_ARRAY_ResourceLoadingLevelFactory.Length
            If level = Self.RESOURCE_LOADING_LEVEL_ARRAY_ResourceLoadingLevelFactory[index].getLevel() Then
                Return Self.RESOURCE_LOADING_LEVEL_ARRAY_ResourceLoadingLevelFactory[index].getName()
            End If
                index :+ 1
            Wend
        End If
        Return JInteger_S.toString(level)
    End Method
End Type

Type ResourceLoadingLevelFactory_S
    Global jinst:ResourceLoadingLevelFactory_S
    Field instance:ResourceLoadingLevelFactory

    Function jc:ResourceLoadingLevelFactory_S()
        If jinst = Null Then
            jinst = New ResourceLoadingLevelFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ResourceLoadingLevelFactory.jinit_ResourceLoadingLevelFactory()
    End Method
    

    Function getInstance:ResourceLoadingLevelFactory()
        Return ResourceLoadingLevelFactory_S.jc().instance
    End Function
End Type

