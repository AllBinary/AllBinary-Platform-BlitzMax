' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses NullUtil Group

Type BasicGroupFactory Extends JObject
    Field NAME:String
    Field NO_SUCH_GROUP:String
    Field GOOD:Group
    Field ENEMY:Group
    Field ENEMY_ON_LEVEL:Group
    Field NONE:Group
    Field GOOD_ARRAY:Group[]
    Field ENEMY_ARRAY:Group[]
    Field ENEMY_ON_LEVEL_ARRAY:Group[]
    Field NONE_ARRAY:Group[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGroupFactory()
        Self.NAME = "GROUP_NAME"
        Self.NO_SUCH_GROUP = "No Such Group: "
        Self.GOOD = New Group.jinit_Group("Good Guys", JR.toShort(Int(0)))
        Self.ENEMY = New Group.jinit_Group("Bad Guys", JR.toShort(Int(1)))
        Self.ENEMY_ON_LEVEL = New Group.jinit_Group("Bad Guys on Level", JR.toShort(Int(2)))
        Self.NONE = New Group.jinit_Group("Not On A Team", JR.toShort(Int(3)))
        Self.GOOD_ARRAY = [Group(Self.GOOD)]
        Self.ENEMY_ARRAY = [Group(Self.ENEMY)]
        Self.ENEMY_ON_LEVEL_ARRAY = [Group(Self.ENEMY), Group(Self.ENEMY_ON_LEVEL)]
        Self.NONE_ARRAY = [Group(Self.NONE)]
    End Method

    Method jinit_BasicGroupFactory:BasicGroupFactory()
        Self.jfields_BasicGroupFactory()
        Return Self
    End Method
End Type

Type BasicGroupFactory_S
    Global jinst:BasicGroupFactory_S
    Field instance:Object

    Function jc:BasicGroupFactory_S()
        If jinst = Null Then
            jinst = New BasicGroupFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:BasicGroupFactory()
        If BasicGroupFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            BasicGroupFactory_S.jc().instance = New BasicGroupFactory.jinit_BasicGroupFactory()
        End If
        Return BasicGroupFactory(BasicGroupFactory_S.jc().instance)
    End Function
End Type

