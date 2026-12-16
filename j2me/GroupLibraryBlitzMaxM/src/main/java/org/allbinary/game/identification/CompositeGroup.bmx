' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses LogUtil Group BasicArrayListD BasicArrayList CommonStrings GroupCommonFactory StringMaker StringUtil

Type CompositeGroup Extends JObject
    Field logUtil_t:LogUtil
    Field groupInterface_CompositeGroup:Group
    Field list_CompositeGroup_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompositeGroup()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_CompositeGroup_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_CompositeGroup:CompositeGroup(groupInterface:Group)
        Self.jfields_CompositeGroup()
        Self.groupInterface_CompositeGroup = groupInterface
        Return Self
    End Method
    

    Method clear()
        Self.list_CompositeGroup_t.clear()
    End Method
    

    Method add(groupInterface:Group)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local groupCommonFactory_l:GroupCommonFactory = GroupCommonFactory_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(groupCommonFactory_l.ADDING_LABEL)
        stringBuffer.append(groupInterface.toString())
        stringBuffer.append(groupCommonFactory_l.TO_LABEL)
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.groupInterface_CompositeGroup))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.ADD)
        Self.list_CompositeGroup_t.add(groupInterface)
    End Method
    

    Method isInGroup:Int(groupInterface:Group)
        If Self.list_CompositeGroup_t.contains(groupInterface) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getGroup:Group()
        Return Self.groupInterface_CompositeGroup
    End Method
End Type

Type CompositeGroup_S
    Global jinst:CompositeGroup_S

    Function jc:CompositeGroup_S()
        If jinst = Null Then
            jinst = New CompositeGroup_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

