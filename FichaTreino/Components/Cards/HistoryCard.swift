//
//  HistoryCard.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

struct HistoryCard: View {

    var body: some View {

        Button(action: {
            // Abrir histórico
        }) {

            HStack(spacing: 16) {

                ZStack {

                    Circle()
                        .fill(
                            ColorTheme.primary.color.opacity(0.10)
                        )
                        .frame(
                            width: 48,
                            height: 48
                        )

                    Image(systemName: "clock")
                        .font(
                            .system(
                                size: 23,
                                weight: .medium
                            )
                        )
                        .foregroundColor(ColorTheme.primary.color)
                }

                VStack(
                    alignment: .leading,
                    spacing: 5
                ) {

                    Text("Histórico")
                        .font(
                            .system(
                                size: 18,
                                weight: .semibold
                            )
                        )
                        .foregroundColor(.black)

                    Text("Acompanhe seus treinos")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(
                        .system(
                            size: 14,
                            weight: .semibold
                        )
                    )
                    .foregroundColor(.gray)
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(20)
            .shadow(
                color: Color.black.opacity(0.05),
                radius: 8,
                x: 0,
                y: 3
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}
