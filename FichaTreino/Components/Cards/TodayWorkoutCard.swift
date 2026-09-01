//
//  TodayWorkoutCard.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

struct TodayWorkoutCard: View {

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 14
        ) {

            Text("TREINO DE HOJE")
                .font(
                    .system(
                        size: 14,
                        weight: .bold
                    )
                )
                .foregroundColor(ColorTheme.primary.color)

            HStack {

                VStack(
                    alignment: .leading,
                    spacing: 7
                ) {

                    Text("Peito e Tríceps")
                        .font(
                            .system(
                                size: 20,
                                weight: .bold
                            )
                        )

                    Text("6 exercícios  •  45 min")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }

                Spacer()

                Button(action: {
                    // Continuar treino
                }) {
                    Text("Continuar")
                        .font(
                            .system(
                                size: 14,
                                weight: .semibold
                            )
                        )
                        .foregroundColor(.white)
                        .padding(
                            .horizontal,
                            20
                        )
                        .padding(
                            .vertical,
                            11
                        )
                        .background(ColorTheme.primary.color)
                        .cornerRadius(20)
                }
            }

            HStack(spacing: 12) {

                GeometryReader { geometry in

                    ZStack(alignment: .leading) {

                        Capsule()
                            .fill(
                                Color.gray.opacity(0.15)
                            )
                            .frame(height: 7)

                        Capsule()
                            .fill(ColorTheme.primary.color)
                            .frame(
                                width: geometry.size.width * 0.60,
                                height: 7
                            )
                    }
                }
                .frame(height: 7)

                Text("60% concluído")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(22)
        .shadow(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 3
        )
    }
}
