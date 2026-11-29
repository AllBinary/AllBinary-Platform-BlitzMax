' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.color
' juses JPanel JColorChooser BorderLayout

Type ColorChooser Extends JPanel
    Field jColorChooser1_ColorChooser:JColorChooser
    

    Method jinit_ColorChooser:ColorChooser()
        Self.jinit_JPanel()
        Self.initComponents()
        Return Self
    End Method
    

    Method initComponents()
        Self.jColorChooser1_ColorChooser = New JColorChooser.jinit_JColorChooser()
        Self.setLayout(New BorderLayout.jinit_BorderLayout())
        Self.add(Self.jColorChooser1_ColorChooser, BorderLayout_S.jc().CENTER)
    End Method
End Type

Type ColorChooser_S
    Global jinst:ColorChooser_S

    Function jc:ColorChooser_S()
        If jinst = Null Then
            jinst = New ColorChooser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

