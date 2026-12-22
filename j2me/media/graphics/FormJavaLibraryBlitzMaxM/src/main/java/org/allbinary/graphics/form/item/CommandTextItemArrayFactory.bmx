' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses BasicArrayListD BasicArrayList Visitor VectorUtil CommandTextItem DisplayInfoSingleton ScreenInfo Command JBoolean ImageItem StringUtil ABCustomItem BasicColor

Type CommandTextItemArrayFactory Extends JObject
    Field list_CommandTextItemArrayFactory_t:BasicArrayList
    Field visitorInterface_CommandTextItemArrayFactory:Visitor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandTextItemArrayFactory()
        Self.list_CommandTextItemArrayFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_CommandTextItemArrayFactory:CommandTextItemArrayFactory(visitorInterface:Visitor)
        Self.jfields_CommandTextItemArrayFactory()
        Self.visitorInterface_CommandTextItemArrayFactory = visitorInterface
        Return Self
    End Method
    

    Method getInstance:ABCustomItem[](vector:Object, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Local vectorUtil_l:VectorUtil = VectorUtil_S.getInstance()
        Local size:Int = vectorUtil_l.getSize(vector)
        Self.list_CommandTextItemArrayFactory_t.clear()
        Local textItem:CommandTextItem
        Local priorityLimit:Int = 7
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local isLargeEnoughDisplayForBigMenu:Int = (displayInfo.isPortrait() And (displayInfo.getLastHeight() >= ScreenInfo_S.getInstance().MEDIUM_WIDTH)) Or ((Not displayInfo.isPortrait()) And (displayInfo.getLastWidth() >= ScreenInfo_S.getInstance().MEDIUM_WIDTH))
        If (Not isLargeEnoughDisplayForBigMenu) And (size > 3) Then
            priorityLimit = 3
        End If
        Local command_l:Command
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            command_l = jcast_CommandTextItemArrayFactory_command(vectorUtil_l.elementAt(vector, index))
            If command_l.getPriority() < priorityLimit Then
                Local aBoolean:JBoolean = JBoolean(Self.visitorInterface_CommandTextItemArrayFactory.visit(command_l))
                If aBoolean.booleanValue() Then
                    textItem = New CommandTextItem.jinit_CommandTextItem(command_l, ImageItem_S.jc().LAYOUT_DEFAULT, StringUtil_S.getInstance().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor)
                    Self.list_CommandTextItemArrayFactory_t.add(textItem)
                End If
            End If
                index :+ 1
            Wend
        End If
        Local textItemArray:ABCustomItem[] = New ABCustomItem[Self.list_CommandTextItemArrayFactory_t.size()]
        Local size2:Int = textItemArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size2
            textItemArray[index] = ABCustomItem(Self.list_CommandTextItemArrayFactory_t.objectArray[index])
                index :+ 1
            Wend
        End If
        Return textItemArray
    End Method
End Type

Type CommandTextItemArrayFactory_S
    Global jinst:CommandTextItemArrayFactory_S

    Function jc:CommandTextItemArrayFactory_S()
        If jinst = Null Then
            jinst = New CommandTextItemArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CommandTextItemArrayFactory_command:Command(o:Object)
    Return Command(o)
End Function

