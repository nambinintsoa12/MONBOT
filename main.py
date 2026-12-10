from kivy.app import App
from kivy.uix.boxlayout import BoxLayout
from kivy.uix.label import Label
from kivy.uix.textinput import TextInput
from kivy.uix.button import Button


class MonBotApp(App):
    def build(self):
        layout = BoxLayout(
            orientation="vertical",
            padding=20,
            spacing=15
        )

        layout.add_widget(Label(
            text="MON BOT INTELLIGENT",
            font_size=25,
            size_hint_y=0.2
        ))

        self.message = TextInput(
            hint_text="Ecris ton message ici...",
            multiline=False,
            size_hint_y=0.15
        )
        layout.add_widget(self.message)

        self.resultat = Label(
            text="Bienvenue ! Ton bot est prêt.",
            size_hint_y=0.4
        )
        layout.add_widget(self.resultat)

        bouton = Button(
            text="ENVOYER",
            size_hint_y=0.2
        )
        bouton.bind(on_press=self.repondre)
        layout.add_widget(bouton)

        return layout

    def repondre(self, instance):
        texte = self.message.text.strip()

        if texte:
            self.resultat.text = "Message reçu : " + texte
        else:
            self.resultat.text = "Ecris d'abord un message."


if __name__ == "__main__":
    MonBotApp().run()
