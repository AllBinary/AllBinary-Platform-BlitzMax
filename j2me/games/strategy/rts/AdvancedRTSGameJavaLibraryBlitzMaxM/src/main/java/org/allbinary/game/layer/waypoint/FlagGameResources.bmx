' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses BasicGameResources StringUtil GameGraphicsResourceUtil Exception

Type FlagGameResources Extends BasicGameResources
    Field NAME:String
    Field RESOURCE_ICON_ANIMATION:String
    Field RESOURCE_ICON_BUILD:String
    Field RESOURCE_ICON:String
    Field ICON_SIZE_FlagGameResources:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FlagGameResources()
        Self.NAME = StringUtil_S.getInstance().EMPTY_STRING
        Self.RESOURCE_ICON_ANIMATION = StringUtil_S.getInstance().EMPTY_STRING
        Self.RESOURCE_ICON_BUILD = StringUtil_S.getInstance().EMPTY_STRING
        Self.RESOURCE_ICON = StringUtil_S.getInstance().EMPTY_STRING
        Self.ICON_SIZE_FlagGameResources = "_64_by_64.png"
    End Method
    

    Method jinit_FlagGameResources:FlagGameResources()
        Self.jinit_BasicGameResources()
        Self.jfields_FlagGameResources()
        Return Self
    End Method
    

    Method append(ROOT:String, sizeString:String)
        Super.append(ROOT, sizeString)
        Local string__l:String = GameGraphicsResourceUtil_S.getInstance().getName()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        BasicGameResources_S.jc().stringBuffer_t.append(FlagGameResources_S.jc().DESTROY)
        BasicGameResources_S.jc().stringBuffer_t.append(string__l)
        BasicGameResources_S.jc().stringBuffer_t.append(sizeString)
        Self.RESOURCE_DESTROY = BasicGameResources_S.jc().stringBuffer_t.toString()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(FlagGameResources_S.jc().ICON)
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        Self.RESOURCE_ICON_ANIMATION = BasicGameResources_S.jc().stringBuffer_t.toString()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        BasicGameResources_S.jc().stringBuffer_t.append(FlagGameResources_S.jc().ICON)
        BasicGameResources_S.jc().stringBuffer_t.append(string__l)
        BasicGameResources_S.jc().stringBuffer_t.append(Self.ICON_SIZE_FlagGameResources)
        Self.RESOURCE_ICON = BasicGameResources_S.jc().stringBuffer_t.toString()
        BasicGameResources_S.jc().stringBuffer_t.delete_(0, BasicGameResources_S.jc().stringBuffer_t.length())
        BasicGameResources_S.jc().stringBuffer_t.append(ROOT)
        BasicGameResources_S.jc().stringBuffer_t.append(FlagGameResources_S.jc().ICON_BUILD)
        BasicGameResources_S.jc().stringBuffer_t.append(string__l)
        BasicGameResources_S.jc().stringBuffer_t.append(Self.ICON_SIZE_FlagGameResources)
        Self.RESOURCE_ICON_BUILD = BasicGameResources_S.jc().stringBuffer_t.toString()
    End Method
End Type

Type FlagGameResources_S
    Global jinst:FlagGameResources_S
    Field ICON:String
    Field BUILD:String
    Field DESTROY:String
    Field ICON_BUILD:String

    Function jc:FlagGameResources_S()
        If jinst = Null Then
            jinst = New FlagGameResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ICON = "_icon"
        Self.BUILD = "_build"
        Self.DESTROY = "_destroy"
        Self.ICON_BUILD = "_icon" + FlagGameResources_S.jc().BUILD
    End Method
End Type

