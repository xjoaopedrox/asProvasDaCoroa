programa
{
	inclua biblioteca Graficos --> g
	inclua biblioteca Teclado --> t
	inclua biblioteca Util --> u
	inclua biblioteca Texto --> tex
	inclua biblioteca Tipos --> tp
	inclua biblioteca Sons --> s
	

	inteiro textoX = 300
	inteiro nomeY = 525
	inteiro dialogoY = 570
	inteiro nomeTamanho = 24
	inteiro dialogoTamanho = 22

	logico jogoAtivo = verdadeiro


	
	
	

	funcao cena0()
	{
		inteiro fundoTrono = g.carregar_imagem("./imagens/tronoVazio.png")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")


		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
		
		g.iniciar_modo_grafico(verdadeiro)
		g.definir_dimensoes_janela(larguraTela, alturaTela)

		fundoTrono = g.redimensionar_imagem(fundoTrono, larguraTela, alturaTela, verdadeiro)

		dialogoHud = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)

		enquanto(verdadeiro)
		{
			g.limpar()

			// Fundo
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoTrono)

			// HUD
			g.definir_opacidade(255)
			g.desenhar_imagem(100, 430, dialogoHud)

			g.renderizar()
		}
	}


	funcao intro()
	{
		inteiro etapa = 0
	
		logico estaApertado = falso
		logico estavaApertado = falso
	
		enquanto(jogoAtivo)
		{
			g.limpar()
	
			se(etapa == 1)
			{
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(36)
	
				g.desenhar_texto(
					330,
					320,
					"A rainha da colônia faleceu,"
				)
	
				g.desenhar_texto(
					370,
					370,
					"deixando seu trono vazio."
				)
			}
	
			senao se(etapa == 2)
			{
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(34)
	
				g.desenhar_texto(
					250,
					290,
					"Agora, sua filha, a princesa da colônia,"
				)
	
				g.desenhar_texto(
					250,
					340,
					"deve assumir a responsabilidade de se tornar"
				)
	
				g.desenhar_texto(
					460,
					390,
					"a nova rainha."
				)
			}
	
			senao se(etapa == 3)
			{
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(36)
	
				g.desenhar_texto(
					300,
					320,
					"Porém, antes de receber a Coroa,"
				)
	
				g.desenhar_texto(
					
					270,
					370,
					"ela precisa cumprir uma antiga tradição."
				)
			}
	
			senao se(etapa == 4)
			{
				retorne
			}
	
			se(t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
	
			se(estaApertado == verdadeiro e estavaApertado == falso)
			{
				etapa = etapa + 1
			}
	
			estavaApertado = estaApertado
	
			g.renderizar()
		}
	}




	funcao menu()
	
	{
		inteiro fundoTrono = g.carregar_imagem("./imagens/tronoVazio.png")
		inteiro coroaOp = g.carregar_imagem("./imagens/coroaIcone.png")

		inteiro larguraTela = 1200, alturaTela = 720

		inteiro fundoTronoNovo
		inteiro coroaOpNovo

		fundoTronoNovo = g.redimensionar_imagem(fundoTrono, larguraTela, alturaTela, verdadeiro)
		coroaOpNovo = g.redimensionar_imagem(coroaOp, 100, 100, verdadeiro)
		
		g.liberar_imagem(fundoTrono)
		g.liberar_imagem(coroaOp)
		
		fundoTrono = fundoTronoNovo
		coroaOp = coroaOpNovo
		


		
		inteiro op  = 0
		enquanto(verdadeiro)
		{
			g.limpar()

			// Fundo
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoTrono)

			g.definir_cor(0xFFCC66)
			g.definir_tamanho_texto(80)
			g.desenhar_texto(larguraTela-820, alturaTela-200, "Iniciar Jogo") //modificar para imagem
			
			g.definir_cor(0xF2E8CF)
			g.desenhar_texto(larguraTela-670, alturaTela-100, "Sair") //modificar para imagem

			//controle da tecla

			se (op == 0)
			{
			    g.desenhar_imagem(larguraTela-390, alturaTela-210, coroaOp)
			
			    se (t.alguma_tecla_pressionada())
			    {
			        se (t.tecla_pressionada(t.TECLA_SETA_ABAIXO))
			        {
			            op = 1
			        }
			        senao se (t.tecla_pressionada(t.TECLA_ENTER))
			        {
			            // ação do Enter aqui

				    	g.liberar_imagem(fundoTrono)
		     		g.liberar_imagem(coroaOp)
		
		    			fundoTrono = 0
		    			coroaOp = 0

		    			retorne
			        }
			    }
			}
			senao
			{
			    g.desenhar_imagem(larguraTela-525, alturaTela-110, coroaOp)
			
			    se (t.alguma_tecla_pressionada())
			    {
			        se (t.tecla_pressionada(t.TECLA_SETA_ACIMA))
			        {
			            op = 0
			        }
			        senao se (t.tecla_pressionada(t.TECLA_ENTER))
			        {
			        	jogoAtivo = falso
			            retorne
			        }
			    }
			}
			
			g.renderizar()
		}
	}

	



	funcao dialogoMultidao()
	{
		inteiro fundoMultidao = g.carregar_imagem("./imagens/fundoMusgoPrincesa.jpg")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")
		
		
		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
		
		inteiro fundoMultidaoNovo
		inteiro dialogoHudNovo
		
		fundoMultidaoNovo = g.redimensionar_imagem(fundoMultidao, larguraTela, alturaTela, verdadeiro)
		dialogoHudNovo = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)
		
		g.liberar_imagem(fundoMultidao)
		g.liberar_imagem(dialogoHud)
		
		fundoMultidao = fundoMultidaoNovo
		dialogoHud = dialogoHudNovo
		
		inteiro etapa = 0
		
		logico estaApertado = falso
		logico estavaApertado = falso
		
		enquanto(jogoAtivo)
		{
			g.limpar()
		
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoMultidao)
		
			g.definir_opacidade(255)
			g.desenhar_imagem(100, 430, dialogoHud)
		
			se (etapa == 0)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Formigas da colônia... escutem com atenção.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Hoje não é um dia comum.")
			}
		
			senao se (etapa == 1)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Nossa Rainha partiu, deixando para trás")
				g.desenhar_texto(textoX, dialogoY + 25,
					"um trono que não pode permanecer vazio.")
			}
		
			senao se (etapa == 2)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Durante muitas gerações, nossa colônia")
				g.desenhar_texto(textoX, dialogoY + 25,
					"seguiu uma antiga tradição.")
			}
		
			senao se (etapa == 3)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Aquela que deseja usar a Coroa")
				g.desenhar_texto(textoX, dialogoY + 25,
					"precisa primeiro provar que é digna dela.")
			}
		
			senao se (etapa == 4)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Não basta nascer na família real.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Não basta possuir sangue de Rainha.")
			}
		
			senao se (etapa == 5)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Uma verdadeira Rainha precisa conquistar")
				g.desenhar_texto(textoX, dialogoY + 25,
					"o respeito daqueles que irá governar.")
			}
		
			senao se (etapa == 6)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Princesa... aproxime-se.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Chegou a hora de enfrentar a primeira Prova.")
			}
		
			senao se (etapa == 7)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Que todos sejam testemunhas.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"A futura Rainha será colocada à prova.")
			}
		
			senao se (etapa == 8)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Princesa, prepare-se.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"A Prova da Coroa está prestes a começar.")
			}
		
			senao se (etapa == 9)
			{
				g.liberar_imagem(fundoMultidao)
				g.liberar_imagem(dialogoHud)
		
				fundoMultidao = 0
				dialogoHud = 0
		
				retorne
			}
		
			se (t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
		
			se (estaApertado == verdadeiro e estavaApertado == falso)
			{
				etapa = etapa + 1
			}
		
			estavaApertado = estaApertado
		
			g.renderizar()
		}
	
	
	}


	
	
	funcao dialogoJokenpo()
	{
		inteiro fundoJokenpo = g.carregar_imagem("./imagens/jokenpo.jpg")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")
		
		
		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
		
		inteiro fundoJokenpoNovo
		inteiro dialogoHudNovo
		
		fundoJokenpoNovo = g.redimensionar_imagem(fundoJokenpo, larguraTela, alturaTela, verdadeiro)
		dialogoHudNovo = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)
		
		g.liberar_imagem(fundoJokenpo)
		g.liberar_imagem(dialogoHud)
		
		fundoJokenpo = fundoJokenpoNovo
		dialogoHud = dialogoHudNovo
		
		inteiro etapa = 0
		
		logico estaApertado = falso
		logico estavaApertado = falso
		
		enquanto(jogoAtivo)
		{
			g.limpar()
		
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoJokenpo)
		
			g.definir_opacidade(255)
			g.desenhar_imagem(100, 430, dialogoHud)
		
			se (etapa == 0)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Princesa, chegou o momento de provar")
				g.desenhar_texto(textoX, dialogoY + 25,
					"que está preparada.")
			}
		
			senao se (etapa == 1)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Toda futura Rainha deve enfrentar")
				g.desenhar_texto(textoX, dialogoY + 25,
					"a Prova da Coroa.")
			}
		
			senao se (etapa == 2)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Esta prova existe há muitas gerações.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Nenhuma Rainha antes de você foi poupada dela.")
			}
		
			senao se (etapa == 3)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Mas não pense que esta prova mede apenas")
				g.desenhar_texto(textoX, dialogoY + 25,
					"força, velocidade ou coragem.")
			}
		
			senao se (etapa == 4)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Uma Rainha precisa saber observar.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Precisa saber pensar antes de agir.")
			}
		
			senao se (etapa == 5)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"E, principalmente, precisa saber agir")
				g.desenhar_texto(textoX, dialogoY + 25,
					"quando chega o momento certo.")
			}
		
			senao se (etapa == 6)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Porque uma decisão tomada tarde demais")
				g.desenhar_texto(textoX, dialogoY + 25,
					"pode ser tão perigosa quanto uma decisão errada.")
			}
		
			senao se (etapa == 7)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Por isso, você irá me enfrentar.")
			}
		
			senao se (etapa == 8)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Não haverá exército.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Não haverá armas.")
			}
		
			senao se (etapa == 9)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Somente você, sua mente")
				g.desenhar_texto(textoX, dialogoY + 25,
					"e aquilo que conseguir aprender com cada rodada.")
			}
		
			senao se (etapa == 10)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Serão dez rodadas de Pedra, Papel e Tesoura.")
			}
		
			senao se (etapa == 11)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"A primeira a conseguir cinco vitórias")
				g.desenhar_texto(textoX, dialogoY + 25,
					"será declarada vencedora.")
			}
		
			senao se (etapa == 12)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Cada escolha terá uma consequência.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Cada erro poderá aproximá-la ou afastá-la da Coroa.")
			}
		
			senao se (etapa == 13)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Não tenha medo de perder uma rodada.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Observe. Aprenda. E escolha novamente.")
			}
		
			senao se (etapa == 14)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Se vencer, provará que está pronta")
				g.desenhar_texto(textoX, dialogoY + 25,
					"para dar o próximo passo em direção à Coroa.")
			}
		
			senao se (etapa == 15)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Agora, Princesa...")
				g.desenhar_texto(textoX, dialogoY + 25,
					"mostre à colônia do que você é capaz.")
			}
		
			senao se (etapa == 16)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY,
					"Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"A Prova da Estratégia começa agora.")
			}
		
			senao se (etapa == 17)
			{
				g.liberar_imagem(fundoJokenpo)
				g.liberar_imagem(dialogoHud)
		
				fundoJokenpo = 0
				dialogoHud = 0
		
				retorne
			}
		
			se (t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
		
			se (estaApertado == verdadeiro e estavaApertado == falso)
			{
				etapa = etapa + 1
			}
		
			estavaApertado = estaApertado
		
			g.renderizar()
		}
		
		
		}

	



	funcao jokenpoDesafio()
	{
		inteiro fundoJokenpo = g.carregar_imagem("./imagens/jokenpo.jpg")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")
	
		inteiro pedraIcon = g.carregar_imagem("./imagens/maoPedra.png")
		inteiro papelIcon = g.carregar_imagem("./imagens/maoPapel.png")
		inteiro tesouraIcon = g.carregar_imagem("./imagens/maoTesoura.png")
	
		inteiro seletorOp = g.carregar_imagem("./imagens/seletor.png")
	
		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
	
	
		inteiro fundoJokenpoRedimensionado
		inteiro dialogoHudRedimensionado
		
		fundoJokenpoRedimensionado = g.redimensionar_imagem(fundoJokenpo, larguraTela, alturaTela, verdadeiro)
		dialogoHudRedimensionado = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)
		
		g.liberar_imagem(fundoJokenpo)
		g.liberar_imagem(dialogoHud)
		
		fundoJokenpo = fundoJokenpoRedimensionado
		dialogoHud = dialogoHudRedimensionado
	
		// Redimensiona os icons
		pedraIcon = g.redimensionar_imagem(pedraIcon, 200, 200, verdadeiro)
		papelIcon = g.redimensionar_imagem(papelIcon, 200, 200, verdadeiro)
		tesouraIcon = g.redimensionar_imagem(tesouraIcon, 200, 200, verdadeiro)
	
		// Seletor
		seletorOp = g.redimensionar_imagem(seletorOp, 215, 210, verdadeiro)
	
		// Pontuaçao

		inteiro pontuacaoAnciaoOriginal = 0
		cadeia pontuacaoAnciaoResultado = "0"
		
		inteiro pontuacaoPrincesaOriginal = 0
		cadeia pontuacaoPrincesaResultado = "0"
		
		// IMAGEM DO RESULTADO
	
		inteiro imagemOriginal = 0
		inteiro imagemResultado = 0
	
	
		inteiro numeroAleatorio
	
		cadeia jokenpo[3]
	
		jokenpo[0] = "papel"
		jokenpo[1] = "pedra"
		jokenpo[2] = "tesoura"
	
	
		logico direitaApertado = falso
		logico estavaDireitaApertado = falso
	
		logico esquerdaApertado = falso
		logico estavaEsquerdaApertado = falso
	
		logico estaApertado = falso
		logico estavaApertado = falso
	
	
		inteiro op = 1
		inteiro tela = 0
	
		numeroAleatorio = u.sorteia(0, 2)
	
	
		enquanto (jogoAtivo)
		{
			
			// TELA 0 - ESCOLHA
			
	
			se (tela == 0)
			
			{
				g.definir_opacidade(255)
				g.desenhar_imagem(0, 0, fundoJokenpo)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)

				// Placar
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(100)
				g.desenhar_texto(larguraTela-570,alturaTela-700,pontuacaoPrincesaResultado)

				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(100)
				g.desenhar_texto(larguraTela-705,alturaTela-700,pontuacaoAnciaoResultado)

	
	
				// Opções
				g.desenhar_imagem(larguraTela-950, alturaTela-220, pedraIcon)
				g.desenhar_imagem(larguraTela-700, alturaTela-220, papelIcon)
				g.desenhar_imagem(larguraTela-450, alturaTela-220, tesouraIcon)
	
				// Seletor
				se (op == 0)
				{
					g.desenhar_imagem(larguraTela-955, alturaTela-220, seletorOp)
				}
	
				se (op == 1)
				{
					g.desenhar_imagem(larguraTela-700, alturaTela-220, seletorOp)
				}
	
				se (op == 2)
				{
					g.desenhar_imagem(larguraTela-455, alturaTela-220, seletorOp)
				}
	
	
				// Controle seta direita
				se (t.tecla_pressionada(t.TECLA_SETA_DIREITA))
				{
					direitaApertado = verdadeiro
				}
				senao
				{
					direitaApertado = falso
				}
	
				se (direitaApertado == verdadeiro e estavaDireitaApertado == falso)
				{
					se (op < 2)
					{
						op = op + 1
					}
				}
	
				estavaDireitaApertado = direitaApertado
	
	
				// Controle seta esquerda
				se (t.tecla_pressionada(t.TECLA_SETA_ESQUERDA))
				{
					esquerdaApertado = verdadeiro
				}
				senao
				{
					esquerdaApertado = falso
				}
	
				se (esquerdaApertado == verdadeiro e estavaEsquerdaApertado == falso)
				{
					se (op > 0)
					{
						op = op - 1
					}
				}
	
				estavaEsquerdaApertado = esquerdaApertado
			}
	
	
			
			// RESULTADOS
			
	
			// Tesoura contra papel
			se (tela == 1)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Parabéns voce ganhou"
				)
				


			}
	
			// Tesoura contra pedra
			senao se (tela == 2)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Infelizmente voce perdeu"
				)
			}
	
			// Tesoura contra tesoura
			senao se (tela == 3)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Curiosamente houve um empate"
				)
			}
	
	
			// Papel contra papel
			senao se (tela == 4)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Curiosamente houve um empate"
				)
			}
	
			// Papel contra pedra
			senao se (tela == 5)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Parabéns voce ganhou"
				)
			}
	
			// Papel contra tesoura
			senao se (tela == 6)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Infelizmente voce perdeu"
				)
			}
	
	
			// Pedra contra papel
			senao se (tela == 7)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Infelizmente voce perdeu"
				)
			}
	
			// Pedra contra pedra
			senao se (tela == 8)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Curiosamente houve um empate"
				)
			}
	
			// Pedra contra tesoura
			senao se (tela == 9)
			{
				g.desenhar_imagem(0, 0, imagemResultado)
	
				g.definir_opacidade(255)
				g.desenhar_imagem(100, 430, dialogoHud)
	
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
	
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Parabéns voce ganhou"
				)
			}
	
	
			
			// CONTROLE DO ENTER
			
	
			se (t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
	
	
			se (estaApertado == verdadeiro e estavaApertado == falso)
			{
				
				// ESCOLHA
				
				se (tela == 0)
				{
					// Novo sorteio
					numeroAleatorio = u.sorteia(0, 2)
	
	
					
					// TESOURA
					
	
					se (op == 2)
					{
						se (jokenpo[numeroAleatorio] == "papel")
						{
							imagemOriginal = g.carregar_imagem("./imagens/tesouraContraPapel.jpg")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0

							pontuacaoPrincesaOriginal = pontuacaoPrincesaOriginal + 1
							pontuacaoPrincesaResultado = tp.inteiro_para_cadeia(pontuacaoPrincesaOriginal, 10)
	


							tela = 1
							

						}
						senao se (jokenpo[numeroAleatorio] == "pedra")
						{
							imagemOriginal = g.carregar_imagem("./imagens/tesouraContraPedra.png")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0


							pontuacaoAnciaoOriginal = pontuacaoAnciaoOriginal + 1
							pontuacaoAnciaoResultado = tp.inteiro_para_cadeia(pontuacaoAnciaoOriginal, 10)
	
							tela = 2
						}
						senao se (jokenpo[numeroAleatorio] == "tesoura")
						{
							imagemOriginal = g.carregar_imagem("./imagens/tesouraContraTesoura.jpg")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0
	
							tela = 3
						}
					}
	
	
					
					// PAPEL
					
	
					se (op == 1)
					{
						se (jokenpo[numeroAleatorio] == "papel")
						{
							imagemOriginal = g.carregar_imagem("./imagens/papelContraPapel.png")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0
	
							tela = 4
						}
						senao se (jokenpo[numeroAleatorio] == "pedra")
						{
							imagemOriginal = g.carregar_imagem("./imagens/papelContraPedra.png")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0

							pontuacaoPrincesaOriginal = pontuacaoPrincesaOriginal + 1
							pontuacaoPrincesaResultado = tp.inteiro_para_cadeia(pontuacaoPrincesaOriginal, 10)
	
							tela = 5
						}
						senao se (jokenpo[numeroAleatorio] == "tesoura")
						{
							imagemOriginal = g.carregar_imagem("./imagens/papelContraTesoura.png")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0

							pontuacaoAnciaoOriginal = pontuacaoAnciaoOriginal + 1
							pontuacaoAnciaoResultado = tp.inteiro_para_cadeia(pontuacaoAnciaoOriginal, 10)
	
							tela = 6
						}
					}
	
	
					
					// PEDRA
					
	
					se (op == 0)
					{
						se (jokenpo[numeroAleatorio] == "papel")
						{
							imagemOriginal = g.carregar_imagem("./imagens/pedraContraPapel.jpeg")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0

							pontuacaoAnciaoOriginal = pontuacaoAnciaoOriginal + 1
							pontuacaoAnciaoResultado = tp.inteiro_para_cadeia(pontuacaoAnciaoOriginal, 10)
	
							tela = 7
						}
						senao se (jokenpo[numeroAleatorio] == "pedra")
						{
							imagemOriginal = g.carregar_imagem("./imagens/pedraContraPedra.png")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0
	
							tela = 8
						}
						senao se (jokenpo[numeroAleatorio] == "tesoura")
						{
							imagemOriginal = g.carregar_imagem("./imagens/pedraContraTesoura.jpg")
							imagemResultado = g.redimensionar_imagem(imagemOriginal, larguraTela, alturaTela, verdadeiro)
	
							g.liberar_imagem(imagemOriginal)
							imagemOriginal = 0

							pontuacaoPrincesaOriginal = pontuacaoPrincesaOriginal + 1
							pontuacaoPrincesaResultado = tp.inteiro_para_cadeia(pontuacaoPrincesaOriginal, 10)
	
	
							tela = 9
						}
					}
				}
	
	
				
				// VOLTA PARA ESCOLHA
	
				senao se (tela >= 1 e tela <= 9)
				{
					g.liberar_imagem(imagemResultado)
					imagemResultado = 0

					se (pontuacaoPrincesaOriginal == 5){
						
					g.liberar_imagem(fundoJokenpo)
					g.liberar_imagem(dialogoHud)
					g.liberar_imagem(imagemOriginal)
					g.liberar_imagem(imagemResultado)
			
					fundoJokenpo = 0
					dialogoHud = 0
					imagemOriginal = 0
					imagemResultado = 0
					
					dialogoCoroacao()
						
						retorne
						}
					senao se(pontuacaoAnciaoOriginal == 5){
						dialogoDerrota()
						retorne
						}
	
					tela = 0
				}
			}
	
	
			estavaApertado = estaApertado
	
			g.renderizar()
		}
	}




	funcao dialogoCoroacao()
		{
		inteiro fundoCoroacao = g.carregar_imagem("./imagens/coroacao.jpg")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")
		
		
		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
		
		inteiro fundoCoroacaoNovo
		inteiro dialogoHudNovo
		
		fundoCoroacaoNovo = g.redimensionar_imagem(fundoCoroacao, larguraTela, alturaTela, verdadeiro)
		dialogoHudNovo = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)
		
		g.liberar_imagem(fundoCoroacao)
		g.liberar_imagem(dialogoHud)
		
		fundoCoroacao = fundoCoroacaoNovo
		dialogoHud = dialogoHudNovo
		
		inteiro etapa = 0
		
		logico estaApertado = falso
		logico estavaApertado = falso
		
		enquanto(jogoAtivo)
		{
			g.limpar()
		
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoCoroacao)
		
			g.definir_opacidade(255)
			g.desenhar_imagem(100, 430, dialogoHud)
		
			se (etapa == 0)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"*se curva diante do trono*")
			}
		
			senao se (etapa == 1)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Princesa... você venceu.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"A Prova da Coroa foi concluída.")
			}
		
			senao se (etapa == 2)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Durante cada rodada, a colônia observou")
				g.desenhar_texto(textoX, dialogoY + 25,
					"cada escolha que você fez.")
			}
		
			senao se (etapa == 3)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Você não mostrou apenas sorte.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Mostrou capacidade de aprender com seus erros.")
			}
		
			senao se (etapa == 4)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Mostrou paciência para esperar.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"E coragem para escolher quando era necessário.")
			}
		
			senao se (etapa == 5)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Olhos para observar.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Mente para pensar.")
			}
		
			senao se (etapa == 6)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"E coragem para agir na hora certa.")
			}
		
			senao se (etapa == 7)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"A colônia testemunhou.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"A tradição foi cumprida.")
			}
		
			senao se (etapa == 8)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Princesa...")
			}
		
			senao se (etapa == 9)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Não.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Minha Rainha.")
			}
		
			senao se (etapa == 10)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"O trono é seu.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"A Coroa é sua.")
			}
		
			senao se (etapa == 11)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Mas lembre-se...")
				g.desenhar_texto(textoX, dialogoY + 25,
					"uma Coroa não é apenas um símbolo de poder.")
			}
		
			senao se (etapa == 12)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Ela é uma promessa.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Uma promessa de proteger aqueles que dependem de você.")
			}
		
			senao se (etapa == 13)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"De ouvir sua colônia.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"E de tomar decisões mesmo quando forem difíceis.")
			}
		
			senao se (etapa == 14)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Ancião Musgo")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Você ainda terá muito a aprender.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"Mas agora poderá aprender como Rainha.")
			}
		
			senao se (etapa == 15)
			{
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"*A colônia se curva diante da nova Rainha.*")
			}
		
			senao se (etapa == 16)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Rainha")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Eu vou honrar a Coroa.")
				g.desenhar_texto(textoX, dialogoY + 25,
					"E vou honrar a colônia.")
			}
		
			senao se (etapa == 17)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(textoX, nomeY, "Rainha")
		
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"Enquanto eu estiver neste trono,")
				g.desenhar_texto(textoX, dialogoY + 25,
					"nenhuma formiga será deixada para trás.")
			}
		
			senao se (etapa == 18)
			{
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(textoX, dialogoY,
					"*A nova Rainha ergue o cetro diante da colônia.*")
			}
		
			senao se (etapa == 19)
			{
				g.liberar_imagem(fundoCoroacao)
				g.liberar_imagem(dialogoHud)
		
				fundoCoroacao = 0
				dialogoHud = 0
		
				jogoAtivo = falso
			}
		
			se (t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
		
			se (estaApertado == verdadeiro e estavaApertado == falso)
			{
				etapa = etapa + 1
			}
		
			estavaApertado = estaApertado
		
			g.renderizar()
		}
	
	
	}


	funcao dialogoDerrota()
	{
		inteiro fundoDerrota = g.carregar_imagem("./imagens/fundoAnciaoVitoria.png")
		inteiro dialogoHud = g.carregar_imagem("./imagens/dialogoHud.png")
		
		inteiro larguraTela = 1200, alturaTela = 720
		inteiro larguraHud = 1000, alturaHud = 340
		
		inteiro fundoDerrotaNovo
		inteiro dialogoHudNovo
		
		fundoDerrotaNovo = g.redimensionar_imagem(fundoDerrota, larguraTela, alturaTela, verdadeiro)
		dialogoHudNovo = g.redimensionar_imagem(dialogoHud, larguraHud, alturaHud, verdadeiro)
		
		g.liberar_imagem(fundoDerrota)
		g.liberar_imagem(dialogoHud)
		
		fundoDerrota = fundoDerrotaNovo
		dialogoHud = dialogoHudNovo
		
		inteiro etapa = 0
		
		logico estaApertado = falso
		logico estavaApertado = falso
		
		enquanto(jogoAtivo)
		{
			g.limpar()
			
			g.definir_opacidade(255)
			g.desenhar_imagem(0, 0, fundoDerrota)
			
			g.definir_opacidade(255)
			g.desenhar_imagem(100, 430, dialogoHud)
			
			se(etapa == 0)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"...A Prova terminou."
				)
			}
			
			senao se(etapa == 1)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Você não alcançou as cinco vitórias, Princesa."
				)
			}
			
			senao se(etapa == 2)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Isso não significa que você falhou."
				)
				
				g.desenhar_texto(
					textoX,
					dialogoY + 25,
					"Significa que ainda não está pronta. E tudo bem."
				)
			}
			
			senao se(etapa == 3)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Observar, pensar e agir..."
				)
				
				g.desenhar_texto(
					textoX,
					dialogoY + 25,
					"Você apressou a mão em algumas rodadas."
				)
				
				g.desenhar_texto(
					textoX,
					dialogoY + 50,
					"Sua mãe também perdeu na primeira vez, sabia?"
				)
			}
			
			senao se(etapa == 4)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"A tradição não diz que você tem apenas uma chance."
				)
				
				g.desenhar_texto(
					textoX,
					dialogoY + 25,
					"Diz que você precisa estar preparada."
				)
			}
			
			senao se(etapa == 5)
			{
				g.definir_cor(g.COR_AMARELO)
				g.definir_tamanho_texto(nomeTamanho)
				g.desenhar_texto(
					textoX,
					nomeY,
					"Ancião Musgo"
				)
				
				g.definir_cor(g.COR_BRANCO)
				g.definir_tamanho_texto(dialogoTamanho)
				g.desenhar_texto(
					textoX,
					dialogoY,
					"Quer tentar novamente?"
				)
			}
			
			
			senao se(etapa == 6)
			{
				g.liberar_imagem(fundoDerrota)
				g.liberar_imagem(dialogoHud)
				
				fundoDerrota = 0
				dialogoHud = 0
				
				jokenpoDesafio()
				
				retorne

			}
			
			se(t.tecla_pressionada(t.TECLA_ENTER))
			{
				estaApertado = verdadeiro
			}
			senao
			{
				estaApertado = falso
			}
			
			se(estaApertado == verdadeiro e estavaApertado == falso)
			{
				etapa = etapa + 1
			}
			
			estavaApertado = estaApertado
			
			g.renderizar()
		}
	}


	

	    
	

		
		
	
	funcao inicio()
	{
		g.iniciar_modo_grafico(verdadeiro)
		g.definir_dimensoes_janela(1200, 720)

		// Música de fundo (toca em loop durante todo o jogo)
		inteiro musica = s.carregar_som("./musica/formigaMusica.mp3")
		inteiro musicaTocando = s.reproduzir_som(musica, verdadeiro)

		menu()
		intro()
		dialogoMultidao()
		dialogoJokenpo()
		jokenpoDesafio() // já leva à coroação (vitória) ou à derrota (com nova tentativa)

		s.interromper_som(musicaTocando)
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 43253; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */