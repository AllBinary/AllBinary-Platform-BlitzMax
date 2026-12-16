' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses LogUtil Group BasicArrayListD BasicArrayList StringMaker StringUtil

Type GroupFactory Extends JObject
    Field logUtil_t:LogUtil
    Field NULL_GROUP_ARRAY:Group[]
    Field list_GroupFactory_t:BasicArrayList
    Field index_GroupFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GroupFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.NULL_GROUP_ARRAY = New Group[0]
        Self.list_GroupFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.index_GroupFactory = 0
    End Method

    Method jinit_GroupFactory:GroupFactory()
        Self.jfields_GroupFactory()
        Return Self
    End Method
    

    Method getNextGroup:Group()
        Local group_l:Group = Group(Self.list_GroupFactory_t.objectArray[Self.index_GroupFactory])
        Self.index_GroupFactory :+ 1
        Return group_l
    End Method
    

    Method getNextGroupByName:Group(name:String)
        Local group_l:Group = Self.getNextGroup()
        group_l.setName(name)
        Return group_l
    End Method
    

    Method init(groups:Int, nameArray:String[])
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local TEAM:String = "Team "
        Self.list_GroupFactory_t.clear()
        Self.index_GroupFactory = 0
        Local size:Int = Self.list_GroupFactory_t.size()
        Local name:String = ""
        #jl1
        While size < groups
            name = stringUtil_l.EMPTY_STRING
            If size < nameArray.Length Then
                name = nameArray[size]
            Else
                stringMaker_l.delete_(0, stringMaker_l.length())
                name = stringMaker_l.append(TEAM).appendint(size).toString()
            End If
            Self.list_GroupFactory_t.add(New Group.jinit_Group(name, JR.toShort(Int((size + 3)))))
            size :+ 1
        Wend
    End Method
End Type

Type GroupFactory_S
    Global jinst:GroupFactory_S
    Field instance:GroupFactory

    Function jc:GroupFactory_S()
        If jinst = Null Then
            jinst = New GroupFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GroupFactory.jinit_GroupFactory()
    End Method
    

    Function getInstance:GroupFactory()
        Return GroupFactory_S.jc().instance
    End Function
End Type

