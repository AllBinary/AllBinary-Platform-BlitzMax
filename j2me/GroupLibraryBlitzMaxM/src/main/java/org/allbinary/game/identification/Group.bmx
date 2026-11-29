' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses GroupInterface StringUtil GroupCommonFactory StringMaker

Type Group Extends JObject Implements GroupInterface
    Field name_Group:String
    Field teamId_Group:Int
    Field string__Group_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Group()
        Self.name_Group = StringUtil_S.getInstance().EMPTY_STRING
        Self.string__Group_t = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_Group:Group(teamName:String, teamId:Int)
        Self.jfields_Group()
        Self.teamId_Group = teamId
        Self.setName(teamName)
        Return Self
    End Method
    

    Method getGroupName:String()
        Return Self.name_Group
    End Method
    

    Method setName(name:String)
        Self.name_Group = name
        Local groupCommonFactory_l:GroupCommonFactory = GroupCommonFactory_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(groupCommonFactory_l.GROUP_NAME_LABEL)
        stringBuffer.append(Self.name_Group)
        stringBuffer.append(groupCommonFactory_l.ID_LABEL)
        stringBuffer.appendshort(Self.teamId_Group)
        Self.string__Group_t = stringBuffer.toString()
    End Method
    

    Method getGroupId:Int()
        Return Self.teamId_Group
    End Method
    

    Method toString:String()
        Return Self.string__Group_t
    End Method
End Type

Type Group_S
    Global jinst:Group_S

    Function jc:Group_S()
        If jinst = Null Then
            jinst = New Group_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

