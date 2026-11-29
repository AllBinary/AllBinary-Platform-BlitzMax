' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses

Type ResourceLoadingLevel Extends JObject
    Field name_ResourceLoadingLevel:String
    Field level_ResourceLoadingLevel:Int
    

    Method jinit_ResourceLoadingLevel:ResourceLoadingLevel(name:String, level:Int)
        Self.name_ResourceLoadingLevel = name
        Self.level_ResourceLoadingLevel = level
        Return Self
    End Method
    

    Method getLevel:Int()
        Return Self.level_ResourceLoadingLevel
    End Method
    

    Method getName:String()
        Return Self.name_ResourceLoadingLevel
    End Method
End Type

Type ResourceLoadingLevel_S
    Global jinst:ResourceLoadingLevel_S

    Function jc:ResourceLoadingLevel_S()
        If jinst = Null Then
            jinst = New ResourceLoadingLevel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

